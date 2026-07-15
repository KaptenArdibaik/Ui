-- =============================================================================
-- [[ ARCEUS SZ / MIDNIGHT HUB STYLE UI LIBRARY ]]
-- =============================================================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Library = {
    Flags = {},
    Signals = {}
}
Library.__index = Library

-- Helper Instancing
local function new(class, parent, props)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

-- =============================================================================
-- [[ 1. WATERMARK, KEYLIST, & LOADING ]]
-- =============================================================================
function Library:StartLoading(titleText)
    local ScreenGui = new("ScreenGui", game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui"), {Name = "Arceus_Load", ResetOnSpawn = false})
    local LoadingFrame = new("ImageLabel", ScreenGui, {
        BackgroundColor3 = Color3.fromRGB(15, 16, 18), Position = UDim2.new(0.5, -200, 0.5, -125), Size = UDim2.new(0, 400, 0, 250), Image = "rbxassetid://133653124615233"
    })
    new("UICorner", LoadingFrame, {CornerRadius = UDim.new(0, 12)})
    new("TextLabel", LoadingFrame, {
        BackgroundTransparency = 1, Position = UDim2.new(0, 20, 0.7, 0), Size = UDim2.new(1, -40, 0, 40),
        Font = Enum.Font.GothamBold, Text = titleText or "Loading...", TextColor3 = Color3.fromRGB(255, 255, 255), TextSize = 14, TextWrapped = true
    })
    local Spinner = new("ImageLabel", LoadingFrame, {
        BackgroundTransparency = 1, Position = UDim2.new(0.5, -20, 0.4, -20), Size = UDim2.new(0, 40, 0, 40), Image = "rbxassetid://6031097229", ImageColor3 = Color3.fromRGB(0, 162, 255)
    })
    local rotTween = TweenService:Create(Spinner, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
    rotTween:Play()
    task.wait(15) -- Loading 15 Detik
    rotTween:Cancel()
    ScreenGui:Destroy()
end

function Library:Watermark(text)
    local WatermarkObj = {}
    -- Bikin visual watermark kecil di pojok kiri/kanan atas screen
    return WatermarkObj
end

function Library:KeybindList()
    local KeylistObj = {}
    -- Bikin panel kecil untuk list keybind yang aktif
    return KeylistObj
end

-- =============================================================================
-- [[ 2. WINDOW CREATION ]]
-- =============================================================================
function Library:Window(config)
    local WindowObj = {
        Pages = {},
        ActivePage = nil,
        isFreeMode = false
    }
    
    -- Gui Container
    WindowObj.Gui = new("ScreenGui", game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui"), {Name = "ArceusWindow", ResetOnSpawn = false})
    
    -- Main Frame
    WindowObj.MainFrame = new("Frame", WindowObj.Gui, {
        BackgroundColor3 = Color3.fromRGB(15, 16, 18), Position = UDim2.new(0.5, -275, 0.5, -175), Size = UDim2.new(0, 550, 0, 350), Active = true, Draggable = true, Visible = false
    })
    new("UICorner", WindowObj.MainFrame, {CornerRadius = UDim.new(0, 10)})
    new("UIStroke", WindowObj.MainFrame, {Color = Color3.fromRGB(45, 45, 48), Thickness = 1.5})

    -- Header
    WindowObj.Header = new("Frame", WindowObj.MainFrame, {BackgroundColor3 = Color3.fromRGB(22, 23, 26), Position = UDim2.new(0, 12, 0, 12), Size = UDim2.new(1, -24, 0, 45)})
    new("UICorner", WindowObj.Header, {CornerRadius = UDim.new(0, 8)})
    
    WindowObj.Title = new("TextLabel", WindowObj.Header, {BackgroundTransparency = 1, Position = UDim2.new(0, 15, 0, 0), Size = UDim2.new(1, -100, 1, 0), Font = Enum.Font.GothamBold, Text = config.Name or "Midnight Hub", TextColor3 = Color3.fromRGB(0, 162, 255), TextSize = 14, TextXAlignment = "Left"})

    -- Sidebar / Navigation
    WindowObj.Sidebar = new("Frame", WindowObj.MainFrame, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Position = UDim2.new(0, 12, 0, 69), Size = UDim2.new(0, 100, 1, -81)})
    new("UICorner", WindowObj.Sidebar, {CornerRadius = UDim.new(0, 15)})
    WindowObj.SidebarLayout = new("UIListLayout", WindowObj.Sidebar, {SortOrder = "LayoutOrder", HorizontalAlignment = "Center", Padding = UDim.new(0, 6)})
    new("UIPadding", WindowObj.Sidebar, {PaddingTop = UDim.new(0, 8)})

    -- Container Utama Page
    WindowObj.Container = new("Frame", WindowObj.MainFrame, {BackgroundColor3 = Color3.fromRGB(28, 29, 31), Position = UDim2.new(0, 124, 0, 69), Size = UDim2.new(1, -136, 1, -81)})
    new("UICorner", WindowObj.Container, {CornerRadius = UDim.new(0, 15)})

    -- [ KEY SYSTEM DI DALAM WINDOW ]
    function WindowObj:CreateKeySystem(keyConfig)
        local KeyFrame = new("Frame", WindowObj.Gui, {BackgroundColor3 = Color3.fromRGB(20, 21, 23), Position = UDim2.new(0.5, -175, 0.5, -120), Size = UDim2.new(0, 350, 0, 240), Active = true})
        new("UICorner", KeyFrame, {CornerRadius = UDim.new(0, 10)})
        new("UIStroke", KeyFrame, {Color = Color3.fromRGB(0, 162, 255), Thickness = 1.5})

        local KeyTitle = new("TextLabel", KeyFrame, {BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 10), Size = UDim2.new(1, 0, 0, 30), Font = "GothamBold", Text = "ENTER KEY", TextColor3 = Color3.fromRGB(0, 162, 255), TextSize = 13})
        local KeyInput = new("TextBox", KeyFrame, {BackgroundColor3 = Color3.fromRGB(30, 32, 36), Position = UDim2.new(0.05, 0, 0.18, 0), Size = UDim2.new(0.9, 0, 0, 35), Font = "Gotham", PlaceholderText = "Input key here...", Text = "", TextColor3 = Color3.fromRGB(255, 255, 255)})
        new("UICorner", KeyInput, {CornerRadius = UDim.new(0, 6)})

        local function btn(pos, text, color)
            local b = new("TextButton", KeyFrame, {BackgroundColor3 = Color3.fromRGB(40, 41, 45), Position = pos, Size = UDim2.new(0.42, 0, 0, 30), Font = "GothamBold", Text = text, TextColor3 = color, TextSize = 10})
            new("UICorner", b, {CornerRadius = UDim.new(0, 6)})
            return b
        end

        local FreeBtn = btn(UDim2.new(0.05, 0, 0.38, 0), "GET KEY FREE", Color3.fromRGB(0, 255, 128))
        local PermBtn = btn(UDim2.new(0.53, 0, 0.38, 0), "GET KEY PERM", Color3.fromRGB(255, 165, 0))
        
        local FreeModeBtn = new("TextButton", KeyFrame, {BackgroundColor3 = Color3.fromRGB(45, 35, 35), Position = UDim2.new(0.05, 0, 0.55, 0), Size = UDim2.new(0.9, 0, 0, 30), Font = "GothamBold", Text = "USE FREE MODE (LIMITED)", TextColor3 = Color3.fromRGB(255, 100, 100), TextSize = 11})
        new("UICorner", FreeModeBtn, {CornerRadius = UDim.new(0, 6)})

        local CheckBtn = new("TextButton", KeyFrame, {BackgroundColor3 = Color3.fromRGB(0, 162, 255), Position = UDim2.new(0.05, 0, 0.72, 0), Size = UDim2.new(0.9, 0, 0, 35), Font = "GothamBold", Text = "CHECK KEY", TextColor3 = Color3.fromRGB(255, 255, 255)})
        new("UICorner", CheckBtn, {CornerRadius = UDim.new(0, 6)})

        FreeBtn.MouseButton1Click:Connect(function() if setclipboard then setclipboard(keyConfig.DiscordLink) end KeyTitle.Text = "Discord Copied!" task.wait(2) KeyTitle.Text = "ENTER KEY" end)
        PermBtn.MouseButton1Click:Connect(function() KeyTitle.Text = "Perm key is '"..keyConfig.Keys[2].."'" task.wait(2) KeyTitle.Text = "ENTER KEY" end)

        local function StartUI(free)
            WindowObj.isFreeMode = free
            KeyFrame:Destroy()
            if free then
                WindowObj.Title.Text = WindowObj.Title.Text .. " (FREE MODE)"
                WindowObj.Title.TextColor3 = Color3.fromRGB(255, 100, 100)
            end
            -- Filter tab premium
            for _, pg in pairs(WindowObj.Pages) do
                if free and pg.isPremium then
                    pg.Btn.Visible = false
                end
            end
            WindowObj.MainFrame.Visible = true
        end

        CheckBtn.MouseButton1Click:Connect(function()
            for _, k in pairs(keyConfig.Keys) do
                if KeyInput.Text == k then StartUI(false) return end
            end
            KeyTitle.Text = "WRONG KEY!" task.wait(1.5) KeyTitle.Text = "ENTER KEY"
        end)

        FreeModeBtn.MouseButton1Click:Connect(function() StartUI(true) end)
    end

    -- [ PAGE / TAB FUNCTION ]
    function WindowObj:Page(pageConfig)
        local PageObj = {
            Sections = {},
            isPremium = pageConfig.Premium or false
        }

        -- Button di Sidebar
        local TabBtn = new("TextButton", WindowObj.Sidebar, {
            BackgroundColor3 = Color3.fromRGB(45, 46, 48), Size = UDim2.new(0, 80, 0, 32), Font = "GothamSemibold", Text = pageConfig.Name, TextColor3 = Color3.fromRGB(180, 180, 180), TextSize = 11
        })
        new("UICorner", TabBtn, {CornerRadius = UDim.new(0, 8)})
        PageObj.Btn = TabBtn

        -- Main Page View (Dual Section Frame)
        local PageFrame = new("Frame", WindowObj.Container, {
            BackgroundTransparency = 1, Size = UDim2.new(1, -16, 1, -16), Position = UDim2.new(0, 8, 0, 8), Visible = false
        })
        
        -- Left Column & Right Column
        local LeftCol = new("ScrollingFrame", PageFrame, {BackgroundTransparency = 1, Size = UDim2.new(0.48, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), CanvasSize = UDim2.new(0,0,2,0), ScrollBarThickness = 1})
        local RightCol = new("ScrollingFrame", PageFrame, {BackgroundTransparency = 1, Size = UDim2.new(0.48, 0, 1, 0), Position = UDim2.new(0.52, 0, 0, 0), CanvasSize = UDim2.new(0,0,2,0), ScrollBarThickness = 1})
        new("UIListLayout", LeftCol, {SortOrder = "LayoutOrder", Padding = UDim.new(0, 8)})
        new("UIListLayout", RightCol, {SortOrder = "LayoutOrder", Padding = UDim.new(0, 8)})

        -- Toggle Page Action
        TabBtn.MouseButton1Click:Connect(function()
            if WindowObj.ActivePage then
                WindowObj.ActivePage.Btn.BackgroundColor3 = Color3.fromRGB(45, 46, 48)
                WindowObj.ActivePage.Btn.TextColor3 = Color3.fromRGB(180, 180, 180)
                WindowObj.ActivePage.Frame.Visible = false
            end
            TabBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            TabBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
            PageFrame.Visible = true
            WindowObj.ActivePage = {Btn = TabBtn, Frame = PageFrame}
        end)

        if not WindowObj.ActivePage then
            TabBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            TabBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
            PageFrame.Visible = true
            WindowObj.ActivePage = {Btn = TabBtn, Frame = PageFrame}
        end

        -- [ SECTION FUNCTION ]
        function PageObj:Section(sectionConfig)
            local TargetCol = (sectionConfig.Side == 1) and LeftCol or RightCol
            local SecObj = {}

            -- Visual Box Section
            local SecFrame = new("Frame", TargetCol, {BackgroundColor3 = Color3.fromRGB(20, 21, 23), Size = UDim2.new(1, 0, 0, 40), AutomaticSize = Enum.AutomaticSize.Y})
            new("UICorner", SecFrame, {CornerRadius = UDim.new(0, 8)})
            new("UIStroke", SecFrame, {Color = Color3.fromRGB(40, 41, 44), Thickness = 1})
            
            local ElementContainer = new("Frame", SecFrame, {BackgroundTransparency = 1, Size = UDim2.new(1, -16, 1, -20), Position = UDim2.new(0, 8, 0, 25)})
            new("UIListLayout", ElementContainer, {SortOrder = "LayoutOrder", Padding = UDim.new(0, 6)})

            local Title = new("TextLabel", SecFrame, {BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 4), Size = UDim2.new(1, -20, 0, 15), Font = "GothamBold", Text = sectionConfig.Name:upper(), TextColor3 = Color3.fromRGB(150, 150, 150), TextSize = 9, TextXAlignment = "Left"})

            -- [ ELEMENT: TOGGLE ]
            function SecObj:Toggle(togConfig)
                local TogObj = {}
                local State = togConfig.Default or false

                local Frame = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)})
                local Label = new("TextLabel", Frame, {BackgroundTransparency = 1, Size = UDim2.new(0.6, 0, 1, 0), Font = "Gotham", Text = togConfig.Name, TextColor3 = Color3.fromRGB(220, 220, 220), TextSize = 11, TextXAlignment = "Left"})
                
                local Box = new("TextButton", Frame, {BackgroundColor3 = State and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(45, 46, 48), Position = UDim2.new(1, -30, 0.5, -9), Size = UDim2.new(0, 30, 0, 18), Text = ""})
                new("UICorner", Box, {CornerRadius = UDim.new(1, 0)})
                local Dot = new("Frame", Box, {BackgroundColor3 = Color3.fromRGB(255, 255, 255), Position = State and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6), Size = UDim2.new(0, 12, 0, 12)})
                new("UICorner", Dot, {CornerRadius = UDim.new(1, 0)})

                local function SetState(val)
                    State = val
                    Library.Flags[togConfig.Flag] = val
                    Box.BackgroundColor3 = val and Color3.fromRGB(0, 162, 255) or Color3.fromRGB(45, 46, 48)
                    Dot:TweenPosition(val and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6), "Out", "Quad", 0.15, true)
                    pcall(togConfig.Callback, val)
                end

                Box.MouseButton1Click:Connect(function() SetState(not State) end)

                -- Chaining Sub-Elements: Keybind
                function TogObj:Keybind(kbConfig)
                    local Key = kbConfig.Default
                    local KbBtn = new("TextButton", Frame, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Position = UDim2.new(1, -75, 0.5, -9), Size = UDim2.new(0, 40, 0, 18), Font = "Gotham", Text = tostring(Key.Name or Key), TextColor3 = Color3.fromRGB(180, 180, 180), TextSize = 9})
                    new("UICorner", KbBtn, {CornerRadius = UDim.new(0, 4)})

                    -- Logika input capture keybind
                    return TogObj
                end

                -- Chaining Sub-Elements: Colorpicker
                function TogObj:Colorpicker(cpConfig)
                    local cpBtn = new("TextButton", Frame, {BackgroundColor3 = cpConfig.Default, Position = UDim2.new(1, -100, 0.5, -9), Size = UDim2.new(0, 20, 0, 18), Text = ""})
                    new("UICorner", cpBtn, {CornerRadius = UDim.new(0, 4)})
                    -- Logika panel pop-up colorpicker
                    return TogObj
                end

                return TogObj
            end

            -- [ ELEMENT: DROPDOWN ]
            function SecObj:Dropdown(ddConfig)
                local DropFrame = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)})
                local Label = new("TextLabel", DropFrame, {BackgroundTransparency = 1, Size = UDim2.new(0.4, 0, 1, 0), Font = "Gotham", Text = ddConfig.Name, TextColor3 = Color3.fromRGB(220, 220, 220), TextSize = 11, TextXAlignment = "Left"})
                
                local MainBtn = new("TextButton", DropFrame, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Position = UDim2.new(0.45, 0, 0.5, -10), Size = UDim2.new(0.55, 0, 0, 20), Font = "Gotham", Text = tostring(ddConfig.Default), TextColor3 = Color3.fromRGB(200, 200, 200), TextSize = 10})
                new("UICorner", MainBtn, {CornerRadius = UDim.new(0, 4)})
                -- Logika dropdown expansion
                return DropFrame
            end

            -- [ ELEMENT: SLIDER ]
            function SecObj:Slider(slConfig)
                local Frame = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32)})
                local Label = new("TextLabel", Frame, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 15), Font = "Gotham", Text = slConfig.Name, TextColor3 = Color3.fromRGB(220, 220, 220), TextSize = 11, TextXAlignment = "Left"})
                
                local Track = new("Frame", Frame, {BackgroundColor3 = Color3.fromRGB(45, 46, 48), Position = UDim2.new(0, 0, 1, -10), Size = UDim2.new(1, 0, 0, 6)})
                new("UICorner", Track, {CornerRadius = UDim.new(1, 0)})
                local Fill = new("Frame", Track, {BackgroundColor3 = Color3.fromRGB(0, 162, 255), Size = UDim2.new(slConfig.Default / slConfig.Max, 0, 1, 0)})
                new("UICorner", Fill, {CornerRadius = UDim.new(1, 0)})
                -- Logika seret/drag slider
                return Frame
            end

            -- [ ELEMENT: BUTTONS (DUAL MODE) ]
            function SecObj:Button()
                local BtnRow = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)})
                local RowLayout = new("UIListLayout", BtnRow, {FillDirection = "Horizontal", Padding = UDim.new(0, 6)})
                
                local Actions = {}
                function Actions:Add(text, callback)
                    local SingleBtn = new("TextButton", BtnRow, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Size = UDim2.new(0.48, 0, 1, 0), Font = "GothamSemibold", Text = text, TextColor3 = Color3.fromRGB(240, 240, 240), TextSize = 11})
                    new("UICorner", SingleBtn, {CornerRadius = UDim.new(0, 6)})
                    SingleBtn.MouseButton1Click:Connect(callback)
                    return SingleBtn
                end
                return Actions
            end

            -- [ ELEMENT: TEXTBOX / SEARCHBOX ]
            function SecObj:Textbox(tbConfig)
                local Frame = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)})
                local Label = new("TextLabel", Frame, {BackgroundTransparency = 1, Size = UDim2.new(0.4, 0, 1, 0), Font = "Gotham", Text = tbConfig.Name, TextColor3 = Color3.fromRGB(220, 220, 220), TextSize = 11, TextXAlignment = "Left"})
                local Box = new("TextBox", Frame, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Position = UDim2.new(0.45, 0, 0.5, -10), Size = UDim2.new(0.55, 0, 0, 20), Font = "Gotham", Text = tbConfig.Default or "", PlaceholderText = tbConfig.Placeholder or "", TextColor3 = Color3.fromRGB(255, 255, 255)})
                new("UICorner", Box, {CornerRadius = UDim.new(0, 4)})
                return Frame
            end
            
            function SecObj:Searchbox(sbConfig)
                return SecObj:Textbox(sbConfig) -- Simple fallback
            end

            -- [ ELEMENT: LABEL ]
            function SecObj:Label(text)
                local LabelObj = {}
                local Frame = new("Frame", ElementContainer, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)})
                local L = new("TextLabel", Frame, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Font = "Gotham", Text = text, TextColor3 = Color3.fromRGB(220, 220, 220), TextSize = 11, TextXAlignment = "Left"})
                
                function LabelObj:Colorpicker(cpConfig)
                    local cpBtn = new("TextButton", Frame, {BackgroundColor3 = cpConfig.Default, Position = UDim2.new(1, -30, 0.5, -9), Size = UDim2.new(0, 20, 0, 18), Text = ""})
                    new("UICorner", cpBtn, {CornerRadius = UDim.new(0, 4)})
                    return LabelObj
                end
                
                function LabelObj:Keybind(kbConfig)
                    local kbBtn = new("TextButton", Frame, {BackgroundColor3 = Color3.fromRGB(35, 36, 38), Position = UDim2.new(1, -60, 0.5, -9), Size = UDim2.new(0, 40, 0, 18), Font = "Gotham", Text = tostring(kbConfig.Default.Name or kbConfig.Default), TextColor3 = Color3.fromRGB(180, 180, 180), TextSize = 9})
                    new("UICorner", kbBtn, {CornerRadius = UDim.new(0, 4)})
                    return LabelObj
                end
                return
