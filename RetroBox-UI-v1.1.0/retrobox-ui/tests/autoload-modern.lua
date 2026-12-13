-- RetroBox 2.14 load-on-open profiles and modern retro finish. Simulated executor files and tweens.
return function(Mock,Library,test)
    local function files()
        local fs={Files={},Folders={}}
        readfile=function(path) return assert(fs.Files[path],"File not found") end
        writefile=function(path,text) fs.Files[path]=text end
        makefolder=function(path) fs.Folders[path]=true end
        isfile=function(path) return fs.Files[path]~=nil end
        isfolder=function(path) return fs.Folders[path]==true end
        delfile=function(path) fs.Files[path]=nil end
        return fs
    end
    local function clearFiles() readfile=nil;writefile=nil;makefolder=nil;isfile=nil;isfolder=nil;listfiles=nil;delfile=nil end
    local function finish(w)
        w:Destroy();Mock.pump(100);Mock.AnimatedTweens=false
        assert(Mock.Connections==0,'Leaked '..Mock.Connections..' connections')
        assert(#Mock.Warnings==0,table.concat(Mock.Warnings,'\n'))
    end
    local function script(options,calls)
        local passed={Id='autoload-script',Title='Meu Script',ConfigFolder='RetroBox/AutoLoad',LoadingScreen=false,ReducedMotion=true}
        for key,value in pairs(options or {}) do passed[key]=value end
        local w=Library:CreateWindow(passed)
        local s=w:CreateTab('Principal'):CreateSection('Funções')
        s:AddToggle({Id='farm',Title='Auto farm',Default=false,Callback=function(v) calls[#calls+1]='farm:'..tostring(v) end})
        s:AddSlider({Id='speed',Title='Velocidade',Min=0,Max=100,Default=16,Callback=function(v) calls[#calls+1]='speed:'..v end})
        return w
    end

    test('a save marked to load on open is applied on the next execution and fires callbacks',function()
        Mock.Warnings={};local fs=files();local calls={}
        local w=script(nil,calls);Mock.pump()
        assert(w:GetAutoLoadConfig()==nil and #calls==0,'nothing is applied without a marker')
        w:SetFlags({farm=true,speed=42},{Silent=true});assert(w:SaveConfig('normal'))
        assert(w:SetAutoLoadConfig('normal') and w:GetAutoLoadConfig()=='normal')
        assert(fs.Files['RetroBox/AutoLoad/autoload.json']:find('normal',1,true),'marker stored next to the saves')
        finish(w);calls={}
        local notices={}
        local reopened=script(nil,calls);local notify=reopened.Notify
        reopened.Notify=function(self,o) notices[#notices+1]=o;return notify(self,o) end
        assert(reopened:GetFlag('farm')==false,'applied after the script builds its controls')
        Mock.pump()
        assert(reopened:GetFlag('farm')==true and reopened:GetFlag('speed')==42 and reopened.AutoLoadedConfig=='normal')
        local fired={};for _,c in ipairs(calls) do fired[c]=true end
        assert(fired['farm:true'] and fired['speed:42'],'saved features are switched on through their callbacks')
        assert(notices[1] and notices[1].Kind=='success' and notices[1].Content=='normal')
        finish(reopened);clearFiles()
    end)

    test('AutoLoad=false defers to ApplyAutoLoad and deleting the save clears the marker',function()
        Mock.Warnings={};local fs=files();local calls={}
        local w=script(nil,calls);Mock.pump();w:SetFlag('farm',true,true);assert(w:SaveConfig('normal'));assert(w:SetAutoLoadConfig('normal'));finish(w)
        calls={};w=script({AutoLoad=false},calls);Mock.pump();assert(w:GetFlag('farm')==false)
        local ok,name=w:ApplyAutoLoad();Mock.pump();assert(ok and name=='normal' and w:GetFlag('farm')==true)
        assert(not w:SetAutoLoadConfig('missing') and w:GetAutoLoadConfig()=='normal')
        assert(w:DeleteConfig('normal') and w:GetAutoLoadConfig()==nil)
        local applied,reason=w:ApplyAutoLoad();assert(not applied and reason=='none')
        assert(not pcall(Library.CreateWindow,Library,{Id='bad-autoload',AutoLoad='yes'}))
        finish(w);clearFiles()
    end)

    test('settings toggle selects the save to load on open and explains its state',function()
        Mock.Warnings={};files();local calls={}
        local w=script(nil,calls);Mock.pump();assert(w:SaveConfig('normal'));assert(w:SaveConfig('pvp'))
        w:ShowSettings(true);Mock.pump()
        local c=w._settingsControls;local toggle=assert(c.AutoLoad)
        c.Profiles:SetValue('pvp');Mock.pump();assert(not toggle:GetValue() and not toggle.Disabled)
        toggle:SetValue(true);Mock.pump()
        assert(w:GetAutoLoadConfig()=='pvp' and toggle.Description:find('pvp',1,true))
        c.Profiles:SetValue('normal');Mock.pump();assert(not toggle:GetValue(),'toggle reflects the selected save')
        c.Profiles:SetValue('pvp');Mock.pump();assert(toggle:GetValue())
        toggle:SetValue(false);Mock.pump();assert(w:GetAutoLoadConfig()==nil)
        assert(w:ExportConfig(true).Flags['__retrobox/config-autoload']==nil)
        finish(w);clearFiles()
        Mock.Warnings={}
        local memory=Library:CreateWindow({Id='autoload-memory',FileStorage=false,LoadingScreen=false,ReducedMotion=true})
        memory:ShowSettings(true);Mock.pump()
        assert(memory._settingsControls.AutoLoad.Disabled and not memory:SetAutoLoadConfig('x'))
        local store={Files={}}
        local custom=Library:CreateWindow({Id='autoload-custom',LoadingScreen=false,ReducedMotion=true,Storage={
            Save=function(name,json) store.Files[name]=json;return true end,Load=function(name) return store.Files[name] end,
            List=function() local r={};for k in pairs(store.Files) do r[#r+1]=k end;return r end,
            GetAutoLoad=function() return store.Auto end,SetAutoLoad=function(name) store.Auto=name;return true end}})
        assert(custom:SaveConfig('mine') and custom:SetAutoLoadConfig('mine') and store.Auto=='mine')
        custom:Destroy();finish(memory)
    end)

    test('buttons press like Win98 and interactive controls get a hover wash',function()
        Mock.Warnings={}
        local w=Library:CreateWindow({Id='modern-retro',Settings=false,FileStorage=false,LoadingScreen=false,ReducedMotion=true})
        local s=w:CreateTab('A'):CreateSection('S')
        local b=s:AddButton({Title='Ação'});local top=b.Button:FindFirstChild('BevelTop')
        assert(top.BackgroundColor3==w.Palette.Highlight)
        b.Button.InputBegan:Fire({UserInputType=Enum.UserInputType.MouseButton1})
        assert(top.BackgroundColor3==w.Palette.Shadow and b.Button:FindFirstChild('BevelBottom').BackgroundColor3==w.Palette.Highlight)
        b.Button.InputEnded:Fire({UserInputType=Enum.UserInputType.MouseButton1});assert(top.BackgroundColor3==w.Palette.Highlight)
        local t=s:AddToggle({Title='Opção'});local wash=assert(t._wash)
        t.Frame.MouseEnter:Fire();assert(wash.BackgroundTransparency<1 and wash.ZIndex==0)
        t.Frame.MouseLeave:Fire();assert(wash.BackgroundTransparency==1)
        t:SetDisabled(true);t.Frame.MouseEnter:Fire();assert(wash.BackgroundTransparency==1)
        assert(s:AddLabel('Texto')._wash==nil)
        local row=s:CreateRow();local inRow=row:AddSlider({Title='Linha'});inRow.Frame.MouseEnter:Fire();assert(inRow._wash.BackgroundTransparency<1)
        w:SetTheme('Hacker');assert(top.BackgroundColor3==w.Palette.Highlight)
        finish(w)
    end)

    test('section ticks, tab pips and the title glint follow Modern and motion preferences',function()
        Mock.Warnings={};Mock.AnimatedTweens=true
        local w=Library:CreateWindow({Id='modern-tabs',Settings=false,FileStorage=false,LoadingScreen=false,Theme='Hacker'})
        local a=w:CreateTab('Um');local b=w:CreateTab('Dois');local section=a:CreateSection('Seção')
        local glint=w.TitleLabel.Parent:FindFirstChild('TitleGlint');assert(glint and glint.Visible,'glint crosses the title bar on open')
        Mock.pump(1);Mock.pump(1);assert(not glint.Visible)
        assert(section.HeaderAccent.Visible and section.HeaderAccent.BackgroundColor3==w.Palette.Accent)
        Mock.pump(1);assert(a._modernPip.Size.Y.Offset==18 and b._modernPip.Size.Y.Offset==0)
        b:Select();Mock.pump(1);assert(b._modernPip.Size.Y.Offset==18 and a._modernPip.Size.Y.Offset==0)
        w:SetModern(false);assert(not w:GetModern() and not section.HeaderAccent.Visible and not b._modernPip.Visible)
        local button=b:CreateSection('S'):AddButton({Title='Clássico'});local top=button.Button:FindFirstChild('BevelTop')
        button.Button.InputBegan:Fire({UserInputType=Enum.UserInputType.MouseButton1});assert(top.BackgroundColor3==w.Palette.Highlight,'classic press keeps the bevel')
        finish(w)
        Mock.Warnings={}
        local classic=Library:CreateWindow({Id='modern-off',Settings=false,FileStorage=false,LoadingScreen=false,Modern=false,ReducedMotion=true})
        local sec=classic:CreateTab('T'):CreateSection('S');assert(not classic:GetModern() and sec.HeaderAccent.Visible==false)
        local toggle=sec:AddToggle({});toggle.Frame.MouseEnter:Fire();assert(toggle._wash.BackgroundTransparency==1)
        assert(not pcall(Library.CreateWindow,Library,{Id='modern-bad',Modern='yes'}))
        finish(classic)
    end)

    test('dropdown options near the bottom stay selectable when pointer coordinates are offset',function()
        Mock.Warnings={}
        local w=Library:CreateWindow({Id='dropdown-inset',Settings=false,FileStorage=false,LoadingScreen=false,ReducedMotion=true})
        local d=w:CreateTab('A'):CreateSection('S'):AddDropdown({Id='mode',Options={'Um','Dois','Três','Quatro'},Default='Um'})
        local press={UserInputType=Enum.UserInputType.MouseButton1}
        d:SetOpen(true);local last=d._rows['Quatro']
        Mock.MousePosition=Vector2.new(5000,5000) -- the reported location falls outside the list (inset offset)
        Mock.Services.UserInputService.InputBegan:Fire(press,false);last.InputBegan:Fire(press)
        Mock.pump(.05);assert(d.Open,'a press that reached an option must not close the list')
        last.Activated:Fire();Mock.pump()
        assert(d:GetValue()=='Quatro' and not d.Open)
        d:SetOpen(true);Mock.Services.UserInputService.InputBegan:Fire(press,false)
        assert(d.Open);Mock.pump(.05);assert(not d.Open,'a real outside press still closes the list')
        d:SetOpen(true);d.Frame.InputBegan:Fire(press);Mock.Services.UserInputService.InputBegan:Fire(press,false);Mock.pump(.05)
        assert(d.Open,'presses on the list body (search, scroll bar) keep it open')
        Mock.MousePosition=nil;d:SetOpen(false);finish(w)
    end)
end
