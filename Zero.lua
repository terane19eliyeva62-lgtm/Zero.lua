local ZraxHub = {}
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

-- Settings Table
local Settings = {
    AimEnabled = false,
    AimDistance = 200,
    SmoothAim = true,
    ESPEnabled = false,
    ESPTeamCheck = true,
    AutoFarmEnabled = false,
    AutoAttackEnabled = false,
    WalkSpeedEnabled = false,
    WalkSpeedValue = 50,
    JumpPowerEnabled = false,
    JumpPowerValue = 100,
    NoFallDamage = false,
    InfiniteJump = false,
    Keybind = Enum.KeyCode.RightShift
}

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZraxHub"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ==================== STARTUP SCREEN ====================
local StartupFrame = Instance.new("Frame")
StartupFrame.Name = "StartupFrame"
StartupFrame.Size = UDim2.new(0, 400, 0, 300)
StartupFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
StartupFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
StartupFrame.BorderSizePixel = 0
StartupFrame.Parent = ScreenGui
StartupFrame.Active = true

local StartupCorner = Instance.new("UICorner")
StartupCorner.CornerRadius = UDim2.new(0, 15, 0, 15)
StartupCorner.Parent = StartupFrame

local StartupGradient = Instance.new("UIGradient")
StartupGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 100)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 100, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(150, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 100))
})
StartupGradient.Parent = StartupFrame
StartupGradient.Rotation = 0

-- RGB Border for Startup
local StartupBorder = Instance.new("Frame")
StartupBorder.Name = "StartupBorder"
StartupBorder.Size = UDim2.new(1, 6, 1, 6)
StartupBorder.Position = UDim2.new(0, -3, 0, -3)
StartupBorder.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
StartupBorder.BorderSizePixel = 0
StartupBorder.Parent = StartupFrame

local StartupBorderCorner = Instance.new("UICorner")
StartupBorderCorner.CornerRadius = UDim2.new(0, 18, 0, 18)
StartupBorderCorner.Parent = StartupBorder

local StartupTitle = Instance.new("TextLabel")
StartupTitle.Name = "StartupTitle"
StartupTitle.Size = UDim2.new(1, 0, 0, 60)
StartupTitle.Position = UDim2.new(0, 0, 0, 50)
StartupTitle.BackgroundTransparency = 1
StartupTitle.Text = "⚡ ZRAX HUB ⚡"
StartupTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
StartupTitle.TextSize = 36
StartupTitle.Font = Enum.Font.GothamBold
StartupTitle.Parent = StartupFrame

local StartupSubtitle = Instance.new("TextLabel")
StartupSubtitle.Name = "StartupSubtitle"
StartupSubtitle.Size = UDim2.new(1, 0, 0, 30)
StartupSubtitle.Position = UDim2.new(0, 0, 0, 110)
StartupSubtitle.BackgroundTransparency = 1
StartupSubtitle.Text = "THE STRONGEST BATTLEGROUNDS"
StartupSubtitle.TextColor3 = Color3.fromRGB(200, 200, 255)
StartupSubtitle.TextSize = 18
StartupSubtitle.Font = Enum.Font.Gotham
StartupSubtitle.Parent = StartupFrame

local LoadingBar = Instance.new("Frame")
LoadingBar.Name = "LoadingBar"
LoadingBar.Size = UDim2.new(0, 300, 0, 8)
LoadingBar.Position = UDim2.new(0.5, -150, 0, 170)
LoadingBar.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
LoadingBar.BorderSizePixel = 0
LoadingBar.Parent = StartupFrame

local LoadingBarCorner = Instance.new("UICorner")
LoadingBarCorner.CornerRadius = UDim2.new(0, 4, 0, 4)
LoadingBarCorner.Parent = LoadingBar

local LoadingFill = Instance.new("Frame")
LoadingFill.Name = "LoadingFill"
LoadingFill.Size = UDim2.new(0, 0, 1, 0)
LoadingFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
LoadingFill.BorderSizePixel = 0
LoadingFill.Parent = LoadingBar

local LoadingFillCorner = Instance.new("UICorner")
LoadingFillCorner.CornerRadius = UDim2.new(0, 4, 0, 4)
LoadingFillCorner.Parent = LoadingFill

local LoadingText = Instance.new("TextLabel")
LoadingText.Name = "LoadingText"
LoadingText.Size = UDim2.new(1, 0, 0, 20)
LoadingText.Position = UDim2.new(0, 0, 0, 185)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Loading... 0%"
LoadingText.TextColor3 = Color3.fromRGB(150, 150, 200)
LoadingText.TextSize = 14
LoadingText.Font = Enum.Font.Gotham
LoadingText.Parent = StartupFrame

-- Animate loading
local loadingProgress = 0
local loadingConnection
loadingConnection = RunService.Heartbeat:Connect(function()
    loadingProgress = loadingProgress + 2
    LoadingFill.Size = UDim2.new(loadingProgress / 100, 0, 1, 0)
    LoadingText.Text = "Loading... " .. math.floor(loadingProgress) .. "%"
    
    -- Animate RGB on border
    local hue = tick() % 5 / 5
    StartupBorder.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
    StartupGradient.Rotation = tick() % 10 * 36
    
    if loadingProgress >= 100 then
        loadingConnection:Disconnect()
        task.wait(0.5)
        StartupFrame:Destroy()
        ZraxHub.CreateMainGUI()
    end
end)

-- ==================== MAIN GUI ====================
function ZraxHub.CreateMainGUI()
    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 500, 0, 450)
    MainFrame.Position = UDim2.new(0.5, -250, 0.5, -225)
    MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    MainFrame.Active = true
    MainFrame.Draggable = true

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim2.new(0, 12, 0, 12)
    MainCorner.Parent = MainFrame

    -- RGB Border for Main
    local MainBorder = Instance.new("Frame")
    MainBorder.Name = "MainBorder"
    MainBorder.Size = UDim2.new(1, 6, 1, 6)
    MainBorder.Position = UDim2.new(0, -3, 0, -3)
    MainBorder.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
    MainBorder.BorderSizePixel = 0
    MainBorder.Parent = MainFrame

    local MainBorderCorner = Instance.new("UICorner")
    MainBorderCorner.CornerRadius = UDim2.new(0, 15, 0, 15)
    MainBorderCorner.Parent = MainBorder

    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Name = "TitleBar"
    TitleBar.Size = UDim2.new(1, 0, 0, 40)
    TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    TitleBar.BorderSizePixel = 0
    TitleBar.Parent = MainFrame

    local TitleBarCorner = Instance.new("UICorner")
    TitleBarCorner.CornerRadius = UDim2.new(0, 12, 0, 0)
    TitleBarCorner.Parent = TitleBar

    local TitleText = Instance.new("TextLabel")
    TitleText.Name = "TitleText"
    TitleText.Size = UDim2.new(1, -80, 1, 0)
    TitleText.Position = UDim2.new(0, 10, 0, 0)
    TitleText.BackgroundTransparency = 1
    TitleText.Text = "⚡ ZRAX HUB - TSB"
    TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
    TitleText.TextSize = 18
    TitleText.Font = Enum.Font.GothamBold
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.Parent = TitleBar

    -- Minimize Button
    local MinimizeBtn = Instance.new("TextButton")
    MinimizeBtn.Name = "MinimizeBtn"
    MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    MinimizeBtn.Position = UDim2.new(1, -70, 0, 5)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
    MinimizeBtn.Text = "—"
    MinimizeBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    MinimizeBtn.TextSize = 16
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.Parent = TitleBar

    local MinimizeCorner = Instance.new("UICorner")
    MinimizeCorner.CornerRadius = UDim2.new(0, 6, 0, 6)
    MinimizeCorner.Parent = MinimizeBtn

    -- Close Button
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Name = "CloseBtn"
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 5)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseBtn.TextSize = 14
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.Parent = TitleBar

    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim2.new(0, 6, 0, 6)
    CloseCorner.Parent = CloseBtn

    -- Tab Container
    local TabContainer = Instance.new("Frame")
    TabContainer.Name = "TabContainer"
    TabContainer.Size = UDim2.new(0, 120, 1, -80)
    TabContainer.Position = UDim2.new(0, 10, 0, 50)
    TabContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    TabContainer.BorderSizePixel = 0
    TabContainer.Parent = MainFrame

    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
    TabCorner.Parent = TabContainer

    local TabLayout = Instance.new("UIListLayout")
    TabLayout.Parent = TabContainer
    TabLayout.Padding = UDim.new(0, 5)

    -- Content Container
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "ContentContainer"
    ContentContainer.Size = UDim2.new(1, -150, 1, -80)
    ContentContainer.Position = UDim2.new(0, 140, 0, 50)
    ContentContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    ContentContainer.BorderSizePixel = 0
    ContentContainer.Parent = MainFrame

    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
    ContentCorner.Parent = ContentContainer

    -- ==================== TABS ====================
    local tabs = {}
    local currentPage = nil

    local function CreateTab(name, icon)
        local TabBtn = Instance.new("TextButton")
        TabBtn.Name = name .. "Tab"
        TabBtn.Size = UDim2.new(1, -10, 0, 35)
        TabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
        TabBtn.Text = icon .. " " .. name
        TabBtn.TextColor3 = Color3.fromRGB(200, 200, 220)
        TabBtn.TextSize = 12
        TabBtn.Font = Enum.Font.Gotham
        TabBtn.Parent = TabContainer

        local TabBtnCorner = Instance.new("UICorner")
        TabBtnCorner.CornerRadius = UDim2.new(0, 6, 0, 6)
        TabBtnCorner.Parent = TabBtn

        local Page = Instance.new("ScrollingFrame")
        Page.Name = name .. "Page"
        Page.Size = UDim2.new(1, -20, 1, -20)
        Page.Position = UDim2.new(0, 10, 0, 10)
        Page.BackgroundTransparency = 1
        Page.BorderSizePixel = 0
        Page.ScrollBarThickness = 4
        Page.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
        Page.CanvasSize = UDim2.new(0, 0, 0, 0)
        Page.Visible = false
        Page.Parent = ContentContainer

        local PageLayout = Instance.new("UIListLayout")
        PageLayout.Parent = Page
        PageLayout.Padding = UDim.new(0, 8)

        PageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            Page.CanvasSize = UDim2.new(0, 0, 0, PageLayout.AbsoluteContentSize.Y + 20)
        end)

        tabs[name] = {button = TabBtn, page = Page}
        return Page
    end

    local function SwitchTab(tabName)
        for name, tab in pairs(tabs) do
            if name == tabName then
                tab.page.Visible = true
                tab.button.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
            else
                tab.page.Visible = false
                tab.button.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
            end
        end
        currentPage = tabName
    end

    -- Create tabs
    local AimPage = CreateTab("Aim", "🎯")
    local ESPPage = CreateTab("ESP", "👁")
    local CombatPage = CreateTab("Combat", "⚔")
    local MovementPage = CreateTab("Movement", "🏃")
    local SettingsPage = CreateTab("Settings", "⚙")

    -- Tab button connections
    for name, tab in pairs(tabs) do
        tab.button.MouseButton1Click:Connect(function()
            SwitchTab(name)
        end)
    end

    -- ==================== TOGGLE FUNCTION ====================
    local function CreateToggle(parent, name, settingKey, callback)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Name = name .. "Frame"
        ToggleFrame.Size = UDim2.new(1, -10, 0, 40)
        ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
        ToggleFrame.Parent = parent

        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
        ToggleCorner.Parent = ToggleFrame

        local ToggleLabel = Instance.new("TextLabel")
        ToggleLabel.Size = UDim2.new(1, -80, 1, 0)
        ToggleLabel.Position = UDim2.new(0, 15, 0, 0)
        ToggleLabel.BackgroundTransparency = 1
        ToggleLabel.Text = name
        ToggleLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
        ToggleLabel.TextSize = 14
        ToggleLabel.Font = Enum.Font.Gotham
        ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
        ToggleLabel.Parent = ToggleFrame

        local ToggleSwitch = Instance.new("TextButton")
        ToggleSwitch.Size = UDim2.new(0, 50, 0, 25)
        ToggleSwitch.Position = UDim2.new(1, -65, 0.5, -12)
        ToggleSwitch.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        ToggleSwitch.Text = "OFF"
        ToggleSwitch.TextColor3 = Color3.fromRGB(150, 150, 170)
        ToggleSwitch.TextSize = 11
        ToggleSwitch.Font = Enum.Font.GothamBold
        ToggleSwitch.Parent = ToggleFrame

        local ToggleSwitchCorner = Instance.new("UICorner")
        ToggleSwitchCorner.CornerRadius = UDim2.new(0, 12, 0, 12)
        ToggleSwitchCorner.Parent = ToggleSwitch

        local enabled = false

        ToggleSwitch.MouseButton1Click:Connect(function()
            enabled = not enabled
            Settings[settingKey] = enabled
            if enabled then
                ToggleSwitch.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
                ToggleSwitch.Text = "ON"
                ToggleSwitch.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                ToggleSwitch.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
                ToggleSwitch.Text = "OFF"
                ToggleSwitch.TextColor3 = Color3.fromRGB(150, 150, 170)
            end
            if callback then callback(enabled) end
        end)

        return ToggleFrame
    end

    -- ==================== SLIDER FUNCTION ====================
    local function CreateSlider(parent, name, minVal, maxVal, settingKey)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Size = UDim2.new(1, -10, 0, 55)
        SliderFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
        SliderFrame.Parent = parent

        local SliderCorner = Instance.new("UICorner")
        SliderCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
        SliderCorner.Parent = SliderFrame

        local SliderLabel = Instance.new("TextLabel")
        SliderLabel.Size = UDim2.new(1, -30, 0, 20)
        SliderLabel.Position = UDim2.new(0, 15, 0, 5)
        SliderLabel.BackgroundTransparency = 1
        SliderLabel.Text = name .. ": " .. Settings[settingKey]
        SliderLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
        SliderLabel.TextSize = 12
        SliderLabel.Font = Enum.Font.Gotham
        SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
        SliderLabel.Parent = SliderFrame

        local SliderBar = Instance.new("Frame")
        SliderBar.Size = UDim2.new(1, -30, 0, 6)
        SliderBar.Position = UDim2.new(0, 15, 0, 32)
        SliderBar.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        SliderBar.BorderSizePixel = 0
        SliderBar.Parent = SliderFrame

        local SliderBarCorner = Instance.new("UICorner")
        SliderBarCorner.CornerRadius = UDim2.new(0, 3, 0, 3)
        SliderBarCorner.Parent = SliderBar

        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((Settings[settingKey] - minVal) / (maxVal - minVal), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
        SliderFill.BorderSizePixel = 0
        SliderFill.Parent = SliderBar

        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim2.new(0, 3, 0, 3)
        SliderFillCorner.Parent = SliderFill

        -- Slider interaction
        local dragging = false
        SliderBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local mousePos = UserInputService:GetMouseLocation()
                local barPos = SliderBar.AbsolutePosition
                local barSize = SliderBar.AbsoluteSize
                local relative = math.clamp((mousePos.X - barPos.X) / barSize.X, 0, 1)
                local value = minVal + (maxVal - minVal) * relative
                Settings[settingKey] = math.floor(value)
                SliderFill.Size = UDim2.new(relative, 0, 1, 0)
                SliderLabel.Text = name .. ": " .. math.floor(value)
            end
        end)

        return SliderFrame
    end

    -- ==================== AIM TAB CONTENT ====================
    CreateToggle(AimPage, "AimBot", "AimEnabled")
    CreateToggle(AimPage, "Smooth Aim", "SmoothAim")
    CreateSlider(AimPage, "Aim Distance", 50, 500, "AimDistance")

    local AimInfo = Instance.new("TextLabel")
    AimInfo.Size = UDim2.new(1, -10, 0, 30)
    AimInfo.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    AimInfo.Text = "Aim features use camera-based targeting"
    AimInfo.TextColor3 = Color3.fromRGB(150, 150, 200)
    AimInfo.TextSize = 11
    AimInfo.Font = Enum.Font.Gotham
    AimInfo.Parent = AimPage

    local AimInfoCorner = Instance.new("UICorner")
    AimInfoCorner.CornerRadius = UDim2.new(0, 6, 0, 6)
    AimInfoCorner.Parent = AimInfo

    -- ==================== ESP TAB CONTENT ====================
    CreateToggle(ESPPage, "Player ESP", "ESPEnabled")
    CreateToggle(ESPPage, "Team Check", "ESPTeamCheck")

    local espParts = {}

    RunService.Heartbeat:Connect(function()
        for player, data in pairs(espParts) do
            if not data.highlight or not data.highlight.Parent then
                espParts[player] = nil
            end
        end

        if Settings.ESPEnabled then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    if Settings.ESPTeamCheck and player.Team == LocalPlayer.Team then continue end
                    if not espParts[player] then
                        local character = player.Character
                        if character then
                            local highlight = Instance.new("Highlight")
                            highlight.FillColor = Color3.fromRGB(255, 50, 50)
                            highlight.OutlineColor = Color3.fromRGB(255, 100, 100)
                            highlight.FillTransparency = 0.5
                            highlight.Parent = character
                            espParts[player] = {highlight = highlight}

                            -- Name tag
                            local head = character:FindFirstChild("Head")
                            if head then
                                local billboard = Instance.new("BillboardGui")
                                billboard.Size = UDim2.new(0, 100, 0, 30)
                                billboard.StudsOffset = Vector3.new(0, 3, 0)
                                billboard.Parent = head
                                local nameLabel = Instance.new("TextLabel")
                                nameLabel.Size = UDim2.new(1, 0, 1, 0)
                                nameLabel.BackgroundTransparency = 1
                                nameLabel.Text = player.Name
                                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                nameLabel.TextSize = 14
                                nameLabel.Font = Enum.Font.GothamBold
                                nameLabel.Parent = billboard
                                espParts[player].billboard = billboard
                            end
                        end
                    end
                end
            end
        else
            for player, data in pairs(espParts) do
                if data.highlight then data.highlight:Destroy() end
                if data.billboard then data.billboard:Destroy() end
                espParts[player] = nil
            end
        end
    end)

    -- ==================== COMBAT TAB CONTENT ====================
    CreateToggle(CombatPage, "Auto Attack", "AutoAttackEnabled")
    CreateToggle(CombatPage, "Auto Farm", "AutoFarmEnabled")

    local StatsLabel = Instance.new("TextLabel")
    StatsLabel.Size = UDim2.new(1, -10, 0, 80)
    StatsLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
    StatsLabel.Text = "Combat Stats:\nKills: 0\nDamage Dealt: 0"
    StatsLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    StatsLabel.TextSize = 13
    StatsLabel.Font = Enum.Font.Gotham
    StatsLabel.TextYAlignment = Enum.TextYAlignment.Top
    StatsLabel.Parent = CombatPage

    local StatsCorner = Instance.new("UICorner")
    StatsCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
    StatsCorner.Parent = StatsLabel

    -- ==================== MOVEMENT TAB CONTENT ====================
    CreateToggle(MovementPage, "Speed Boost", "WalkSpeedEnabled", function(state)
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("Humanoid") then
            character.Humanoid.WalkSpeed = state and Settings.WalkSpeedValue or 16
        end
    end)

    CreateToggle(MovementPage, "Jump Boost", "JumpPowerEnabled", function(state)
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("Humanoid") then
            character.Humanoid.JumpPower = state and Settings.JumpPowerValue or 50
            character.Humanoid.UseJumpPower = true
        end
    end)

    CreateSlider(MovementPage, "WalkSpeed", 16, 200, "WalkSpeedValue")
    CreateSlider(MovementPage, "JumpPower", 50, 300, "JumpPowerValue")

    -- ==================== SETTINGS TAB CONTENT ====================
    CreateToggle(SettingsPage, "No Fall Damage", "NoFallDamage")
    CreateToggle(SettingsPage, "Infinite Jump", "InfiniteJump")

    local KeybindLabel = Instance.new("TextLabel")
    KeybindLabel.Size = UDim2.new(1, -10, 0, 40)
    KeybindLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
    KeybindLabel.Text = "Menu Key: RightShift"
    KeybindLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    KeybindLabel.TextSize = 13
    KeybindLabel.Font = Enum.Font.Gotham
    KeybindLabel.Parent = SettingsPage

    local KeybindCorner = Instance.new("UICorner")
    KeybindCorner.CornerRadius = UDim2.new(0, 8, 0, 8)
    KeybindCorner.Parent = KeybindLabel

    -- Initial tab
    SwitchTab("Aim")

    -- ==================== MAIN FEATURES LOOP ====================
    RunService.Heartbeat:Connect(function()
        local character = LocalPlayer.Character
        if not character then return end
        local humanoid = character:FindFirstChild("Humanoid")
        if not humanoid then return end

        -- WalkSpeed
        if Settings.WalkSpeedEnabled then
            humanoid.WalkSpeed = Settings.WalkSpeedValue
        end

        -- JumpPower
        if Settings.JumpPowerEnabled then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = Settings.JumpPowerValue
        end

        -- No Fall Damage
        if Settings.NoFallDamage then
            humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        end

        -- AimBot
        if Settings.AimEnabled then
            local closestPlayer = nil
            local closestDist = Settings.AimDistance

            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
                    if rootPart then
                        local dist = (rootPart.Position - Camera.CFrame.Position).Magnitude
                        if dist < closestDist then
                            closestDist = dist
                            closestPlayer = player
                        end
                    end
                end
            end

            if closestPlayer and closestPlayer.Character then
                local head = closestPlayer.Character:FindFirstChild("Head")
                if head then
                    if Settings.SmoothAim then
                        local target = head.Position
                        local currentCF = Camera.CFrame
                        Camera.CFrame = currentCF:Lerp(CFrame.new(currentCF.Position, target), 0.1)
                    else
                        Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position)
                    end
                end
            end
        end
    end)

    -- Infinite Jump
    UserInputService.JumpRequest:Connect(function()
        if Settings.InfiniteJump then
            local character = LocalPlayer.Character
            if character and character:FindFirstChild("Humanoid") then
                character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)

    -- ==================== WINDOW CONTROLS ====================
    local minimized = false
    MinimizeBtn.MouseButton1Click:Connect(function()
        minimized = not minimized
        if minimized then
            MainFrame.Size = UDim2.new(0, 500, 0, 40)
            TabContainer.Visible = false
            ContentContainer.Visible = false
        else
            MainFrame.Size = UDim2.new(0, 500, 0, 450)
            TabContainer.Visible = true
            ContentContainer.Visible = true
        end
    end)

    CloseBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    -- Keybind toggle
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and input.KeyCode == Settings.Keybind then
            MainFrame.Visible = not MainFrame.Visible
        end
    end)

    -- Mobile: Add small toggle button
    local MobileToggle = Instance.new("TextButton")
    MobileToggle.Name = "MobileToggle"
    MobileToggle.Size = UDim2.new(0, 50, 0, 50)
    MobileToggle.Position = UDim2.new(0, 10, 0, 10)
    MobileToggle.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
    MobileToggle.Text = "ZR"
    MobileToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    MobileToggle.TextSize = 18
    MobileToggle.Font = Enum.Font.GothamBold
    MobileToggle.Parent = ScreenGui

    local MobileCorner = Instance.new("UICorner")
    MobileCorner.CornerRadius = UDim2.new(0, 25, 0, 25)
    MobileCorner.Parent = MobileToggle

    MobileToggle.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)

    -- RGB Animation for borders
    RunService.Heartbeat:Connect(function()
        local hue = tick() % 5 / 5
        MainBorder.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
        MobileToggle.BackgroundColor3 = Color3.fromHSV((hue + 0.3) % 1, 1, 1)
    end)
end

-- ==================== MINIMIZE TOGGLE ====================
-- (Handled above)

return ZraxHub
