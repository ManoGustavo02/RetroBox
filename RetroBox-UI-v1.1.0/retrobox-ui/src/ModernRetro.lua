-- RetroBox 2.14 modern retro finish: the same bevels, pixels and palettes,
-- with depth and motion. Every effect follows the theme registry and the
-- motion preferences, and Modern=false restores the classic presentation.
do
    local hoverTypes={Toggle=true,Slider=true,Dropdown=true,Input=true,Keybind=true,ColorPicker=true,Segmented=true,RangeSlider=true,Number=true}
    local function modern(window) return window.Modern~=false end

    -- 1. Win98 press: the four bevel edges swap while a button is held.
    local function setPressed(window,object,pressed)
        if not object or not object.Parent or object:GetAttribute("RetroBoxPressed")==pressed then return end
        local top,left,bottom,right=object:FindFirstChild("BevelTop"),object:FindFirstChild("BevelLeft"),object:FindFirstChild("BevelBottom"),object:FindFirstChild("BevelRight")
        if not (top and left and bottom and right) then return end
        object:SetAttribute("RetroBoxPressed",pressed)
        local bright,dark=pressed and "Shadow" or "Highlight",pressed and "Highlight" or "Shadow"
        window:_bind(top,{BackgroundColor3=bright});window:_bind(left,{BackgroundColor3=bright})
        window:_bind(bottom,{BackgroundColor3=dark});window:_bind(right,{BackgroundColor3=dark})
    end
    local feedback=Window._buttonFeedback
    function Window:_buttonFeedback(object,owner,phase)
        feedback(self,object,owner,phase)
        if self.Destroyed or not object or not object.Parent then return end
        if phase=="down" then setPressed(self,object,modern(self) and not owner.Disabled)
        elseif phase=="up" or phase=="leave" or phase=="reset" or phase=="activate" then setPressed(self,object,false) end
    end

    -- 2. Hover wash behind interactive controls (beneath their labels).
    local function attachWash(control)
        if not control or control.Destroyed or control._wash or not hoverTypes[control.Type] then return control end
        local window=control._window
        local wash=frame(window,control.Frame,{Name="HoverWash",Position=U2(-6,-4),Size=UDim2.new(1,12,1,8),BackgroundTransparency=1,Active=false,ZIndex=0},"Highlight")
        control._wash=wash
        local function eligible()
            local parent=control.Frame.Parent
            return modern(window) and not control.Disabled and parent and (parent==control._section.Content or control._section._isRow and parent==control._section.Frame)
        end
        connect(control,control.Frame.MouseEnter,function()
            if eligible() then window:_motion(wash,{BackgroundTransparency=.55},.12,"hover-wash",control) end
        end)
        connect(control,control.Frame.MouseLeave,function() window:_motion(wash,{BackgroundTransparency=1},.16,"hover-wash",control) end)
        return control
    end
    for kind in pairs(hoverTypes) do
        local method="Add"..kind
        local original=Section[method]
        if type(original)=="function" then
            Section[method]=function(self,...)
                return attachWash(original(self,...))
            end
        end
    end

    -- 3. Section headers: accent tick under the title and an accent icon.
    local createSection=Tab.CreateSection
    function Tab:CreateSection(...)
        local section=createSection(self,...)
        local window=self._window
        section.HeaderAccent=frame(window,section.HeaderRow,{Name="HeaderAccent",Position=UDim2.new(0,0,1,-1),Size=U2(18,2),Active=false,Visible=modern(window)},"Accent")
        if modern(window) and section._titleIcon then section._titleIcon:SetRole("Accent") end
        return section
    end
    local reveal=Window._revealPage
    function Window:_revealPage(tab)
        if reveal then reveal(self,tab) end
        if not modern(self) or not self:_motionAllowed(tab.Container) then return end
        for _,section in ipairs(tab.Sections) do
            local tick=section.HeaderAccent
            if tick and tick.Parent and section.Frame.Visible then
                tick.Size=U2(0,2)
                self:_motion(tick,{Size=U2(18,2)},.36,"section-tick",section,nil,{Easing="Quint"})
            end
        end
    end

    -- 4. Tabs: a side pip that grows on the active tab, smoother page entry.
    local renderSelection=Tab._renderSelection
    function Tab:_renderSelection()
        renderSelection(self)
        if not self.Button or self.Destroyed then return end
        local window=self._window;local active=window.ActiveTab==self
        local pip=self._modernPip
        if not pip then
            pip=frame(window,self.Button,{Name="TabPip",AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,0,.5,0),Size=U2(3,0),Active=false,ZIndex=self.Button.ZIndex+3},"AccentText")
            self._modernPip=pip
        end
        pip.Visible=modern(window)
        local goal=U2(3,active and 18 or 0)
        if self._pipActive~=active then
            self._pipActive=active
            window:_motion(pip,{Size=goal},active and .3 or .14,"tab-pip",self,nil,active and {Easing="Back"} or nil)
        end
    end
    local createTab=Window.CreateTab
    function Window:CreateTab(...)
        local tab=createTab(self,...)
        if not tab.Destroyed then tab:_renderSelection() end
        return tab
    end
    local select=Tab.Select
    function Tab:Select(...)
        local window=self._window
        local entering=window.ActiveTab~=self or self.Frame.Visible==false
        local result=select(self,...)
        if entering and modern(window) and window:_motionAllowed(self.Container) then
            self.Container.Position=U2(0,window.Animations.Intensity=="Subtle" and 3 or 10)
            window:_motion(self.Container,{Position=U2(0,0)},.26,"tab",self,nil,{Easing="Quint"})
        end
        return result
    end

    -- 5. A dithered pixel glint crosses the title bar when the window opens.
    function Window:_titleGlint()
        if not modern(self) or self.Destroyed or not self.TitleLabel then return end
        local header=self.TitleLabel.Parent
        if not header or not header.Parent or not self:_motionAllowed(header) or self.Animations.Intensity~="Normal" then return end
        local glint=header:FindFirstChild("TitleGlint")
        if not glint then
            glint=frame(self,header,{Name="TitleGlint",Size=UDim2.new(0,24,1,0),BackgroundTransparency=1,Active=false,ZIndex=header.ZIndex+1})
            for index,transparency in ipairs({.86,.72,.86}) do
                frame(self,glint,{Name="GlintBand",Position=U2((index-1)*8,0),Size=UDim2.new(0,index==2 and 8 or 6,1,0),BackgroundTransparency=transparency,Active=false,ZIndex=header.ZIndex+1},"Highlight")
            end
        end
        self:_cancelAnimations(glint,false)
        glint.Visible=true;glint.Position=UDim2.new(0,0,0,0)
        self:_animate(glint,{Position=UDim2.new(1,-24,0,0)},.7,"title-glint",self,function()
            if glint.Parent then glint.Visible=false end
        end,{Easing="Quint",Direction="InOut"})
    end
    local powerOn=Window._powerOn
    function Window:_powerOn(...)
        powerOn(self,...)
        self:_titleGlint()
    end

    -- Public switch. Modern=false keeps the classic RetroBox presentation.
    function Window:SetModern(value)
        assert(type(value)=="boolean","Modern must be a boolean")
        self.Modern=value
        for _,tab in ipairs(self.Tabs) do
            if tab._modernPip then tab._modernPip.Visible=value end
            for _,section in ipairs(tab.Sections) do
                if section.HeaderAccent then section.HeaderAccent.Visible=value end
                if section._titleIcon then section._titleIcon:SetRole(value and "Accent" or "Muted") end
            end
        end
        for _,control in pairs(self.Controls) do if control._wash then self:_cancelAnimations(control._wash,false);control._wash.BackgroundTransparency=1 end end
        return self
    end
    function Window:GetModern() return self.Modern~=false end
    local createWindow=Library.CreateWindow
    function Library:CreateWindow(options)
        options=options or {}
        assert(options.Modern==nil or type(options.Modern)=="boolean","Modern must be a boolean")
        local window=createWindow(self,options)
        if options.Modern==false then window:SetModern(false) else window.Modern=true end
        return window
    end
end
