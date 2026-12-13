-- RetroBox 2.14 automatic profile loading. The chosen profile name is kept
-- next to the saved profiles, so it survives new executions. Loading runs
-- after the script has built its controls and fires their callbacks.
do
    -- File storage gains an optional marker; custom adapters may provide the
    -- same pair (GetAutoLoad/SetAutoLoad) to support the feature.
    local createFileStorage=Library.CreateFileStorage
    function Library:CreateFileStorage(folder)
        local adapter,reason=createFileStorage(self,folder)
        if not adapter then return adapter,reason end
        local read,write,mkdir=readfile,writefile,makefolder
        local hasFile=type(isfile)=="function" and isfile or nil
        local hasFolder=type(isfolder)=="function" and isfolder or nil
        local marker=adapter.Folder.."/autoload.json"
        local function ensureFolders()
            local path=""
            for segment in adapter.Folder:gmatch("[^/]+") do
                path=path=="" and segment or path.."/"..segment
                if not hasFolder or not hasFolder(path) then mkdir(path) end
            end
        end
        adapter.GetAutoLoad=function()
            if hasFile and not hasFile(marker) then return nil end
            local ok,text=pcall(read,marker)
            if not ok or type(text)~="string" or #text>4096 then return nil end
            local decoded,data=pcall(HttpService.JSONDecode,HttpService,text)
            if decoded and type(data)=="table" and data.Schema==1 and type(data.Name)=="string" and pcall(profileName,data.Name) then return data.Name end
            return nil
        end
        adapter.SetAutoLoad=function(name)
            if name~=nil then profileName(name) end
            ensureFolders()
            local result=write(marker,HttpService:JSONEncode(name and {Schema=1,Name=name} or {Schema=1}))
            assert(result~=false,"Executor refused to write the automatic loading marker")
            return true
        end
        return adapter
    end
    function Window:_autoLoadStore()
        local storage=self.Storage
        if storage and type(storage.GetAutoLoad)=="function" and type(storage.SetAutoLoad)=="function" then return storage end
    end
    function Window:GetAutoLoadConfig()
        local storage=self:_autoLoadStore()
        if not storage then return nil,"unsupported" end
        local ok,name=pcall(storage.GetAutoLoad)
        if ok and type(name)=="string" and pcall(profileName,name) then return name end
        return nil
    end
    function Window:SetAutoLoadConfig(name)
        if self.Destroyed then return false,"Window has been destroyed" end
        local storage=self:_autoLoadStore()
        if not storage then return false,"Storage does not support automatic loading" end
        if name==false then name=nil end
        local ok,err=pcall(function()
            if name~=nil then
                profileName(name)
                local known,reason=self:GetConfigNames(); assert(not reason,reason)
                assert(table.find(known,name),"Profile was not found")
            end
            local saved,reason=storage.SetAutoLoad(name)
            assert(saved~=false,reason or "Storage refused the automatic loading marker")
        end)
        if ok and self._refreshProfiles then self:_refreshProfiles() end
        return ok,not ok and tostring(err) or nil
    end
    function Window:ApplyAutoLoad(options)
        if self.Destroyed then return false,"Window has been destroyed" end
        local name=self:GetAutoLoadConfig()
        if not name then return false,"none" end
        local ok,err=self:LoadConfig(name,options)
        if ok then
            self.AutoLoadedConfig=name
            self:Notify({Title=self:_t17("Configuração aplicada","Configuration applied"),Content=name,Kind="success",Icon="load",Duration=3})
        else
            self:Notify({Title=self:_t17("Não foi possível carregar ao abrir","Could not load on open"),Content=name..": "..tostring(err),Kind="error"})
        end
        if self._refreshProfiles then self:_refreshProfiles() end
        return ok,ok and name or tostring(err)
    end
    local deleteConfig=Window.DeleteConfig
    function Window:DeleteConfig(name)
        local wasAutoLoad=self:GetAutoLoadConfig()==name
        local ok,result=deleteConfig(self,name)
        if ok and wasAutoLoad then self:SetAutoLoadConfig(nil) end
        return ok,result
    end
    function Window:_syncAutoLoadToggle()
        local controls=self._settingsControls
        local toggle=controls and controls.AutoLoad
        if not toggle or toggle.Destroyed then return end
        local supported=self:_autoLoadStore()~=nil
        local current=supported and self:GetAutoLoadConfig() or nil
        local selected=controls.Profiles:GetValue()
        self._syncingAutoLoad=true
        toggle:SetValue(current~=nil and current==selected,true)
        self._syncingAutoLoad=false
        toggle:SetDisabled(not supported or not selected)
        toggle:SetDescription(not supported and self:_t17("Disponível quando o executor permite salvar arquivos.","Available when the executor can save files.")
            or current and self:_t17("Ao abrir o script, aplicar: ","When the script opens, apply: ")..current
            or self:_t17("Nenhum save é aplicado ao abrir. Selecione um save e ative.","No save is applied on open. Select a save and turn this on."))
    end
    local createSettings=Window._createSettings
    function Window:_createSettings()
        local existed=self._settingsTab~=nil
        createSettings(self)
        local controls=self._settingsControls
        if existed or not controls or controls.AutoLoad then return end
        local section=controls.ProfileStatus._section
        controls.AutoLoad=section:AddToggle({Id="__retrobox/config-autoload",Internal=true,Persist=false,Icon="load",
            Title=self:_t17("Carregar ao abrir","Load on open"),Description=" ",Default=false,Callback=function(value)
                if self._syncingAutoLoad or self.Destroyed then return end
                local selected=controls.Profiles:GetValue()
                local ok,err
                if value then ok,err=self:SetAutoLoadConfig(selected) else ok,err=self:SetAutoLoadConfig(nil) end
                if ok then
                    self:Notify({Title=self:_t17(value and "Carregar ao abrir: ativado" or "Carregar ao abrir: desativado",value and "Load on open: on" or "Load on open: off"),
                        Content=value and selected or self:_t17("Nenhum save será aplicado ao abrir.","No save will be applied on open."),Kind=value and "success" or "normal",Icon="load"})
                else
                    self:Notify({Title=self:_text("error"),Content=err,Kind="error"})
                end
                self:_syncAutoLoadToggle()
            end})
        controls.Profiles:OnChanged(function() if not self.Destroyed then self:_syncAutoLoadToggle() end end)
        self:_syncAutoLoadToggle()
    end
    local refreshProfiles=Window._refreshProfiles
    function Window:_refreshProfiles(...)
        local known,err=refreshProfiles(self,...)
        self:_syncAutoLoadToggle()
        return known,err
    end
    local createWindow=Library.CreateWindow
    function Library:CreateWindow(options)
        options=options or {}
        assert(options.AutoLoad==nil or type(options.AutoLoad)=="boolean","AutoLoad must be a boolean")
        local window=createWindow(self,options)
        if options.AutoLoad~=false and window:_autoLoadStore() then
            -- Deferred: the script creates its tabs and controls right after
            -- CreateWindow returns, and LoadConfig needs those controls.
            local pending=task.defer(function()
                if window.Destroyed then return end
                window._resources:Remove("autoload",true)
                window:ApplyAutoLoad()
            end)
            window._resources:Add(pending,function(thread) if coroutine.status(thread)=="suspended" then task.cancel(thread) end end,"autoload")
        end
        return window
    end
end
