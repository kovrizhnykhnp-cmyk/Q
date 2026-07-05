--[[
  🔥 PRO HACK MENU v4.2 - ИСПРАВЛЕННАЯ ВЕРСИЯ 🔥
  - Компактный размер (400x450)
  - Закрытие: ПКМ, кнопка ✕, INSERT
  - Все функции работают стабильно
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Состояния
local Enabled = {
    ESP = false,
    Invis = false,
    Speed = false,
    Jump = false,
    Noclip = false,
    Fly = false,
    AntiAFK = false,
    AutoGrab = false,
    FullBright = false,
    Teleport = false
}

-- Значения
local Values = {
    Speed = 2,
    Jump = 2.5,
    Fly = 50
}

-- Коннекты и объекты
local Connections = {}
local Highlights = {}
local MenuOpen = true

-- Цвета
local Colors = {
    Background = Color3.fromRGB(20, 20, 30),
    Secondary = Color3.fromRGB(30, 30, 45),
    Accent = Color3.fromRGB(100, 60, 255),
    Green = Color3.fromRGB(40, 200, 100),
    Red = Color3.fromRGB(255, 60, 60),
    Text = Color3.fromRGB(255, 255, 255),
    TextSecondary = Color3.fromRGB(160, 160, 180)
}

-- Функция плавного появления
local function TweenColor(obj, prop, target, time)
    TweenService:Create(obj, TweenInfo.new(time), {[prop]: target}):Play()
end

-- Создание GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ProHackMenu"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Ждем загрузки PlayerGui
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
Gui.Parent = PlayerGui

-- Главный контейнер (компактный размер)
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 400, 0, 450)
Main.Position = UDim2.new(0.5, -200, 0.5, -225)
Main.BackgroundColor3 = Colors.Background
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

-- Тень
local Shadow = Instance.new("Frame")
Shadow.Size = UDim2.new(1, 10, 1, 10)
Shadow.Position = UDim2.new(0, -5, 0, -5)
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.5
Shadow.BorderSizePixel = 0
Shadow.ZIndex = 0
Shadow.Parent = Main

-- Скругление
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = Main

-- Градиентная полоса сверху
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 3)
TopBar.BackgroundColor3 = Colors.Accent
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

-- Компактный заголовок
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Header.BorderSizePixel = 0
Header.Parent = Main

-- Название
local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0, 140, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "⚡ HACK MENU"
TitleText.TextColor3 = Colors.Text
TitleText.TextScaled = true
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = Header

-- Версия
local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(0, 40, 0, 16)
Version.Position = UDim2.new(0, 155, 0, 10)
Version.BackgroundColor3 = Colors.Accent
Version.BorderSizePixel = 0
Version.Text = "v4.2"
Version.TextColor3 = Colors.Text
Version.TextScaled = true
Version.Font = Enum.Font.GothamBold
Version.Parent = Header

local VersionCorner = Instance.new("UICorner")
VersionCorner.CornerRadius = UDim.new(0, 3)
VersionCorner.Parent = Version

-- Кнопка закрытия
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -30, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255, 0.15)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Colors.Text
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 5)
CloseCorner.Parent = CloseBtn

-- Функции открытия/закрытия
local function HideMenu()
    MenuOpen = false
    Main.Visible = false
end

local function ShowMenu()
    MenuOpen = true
    Main.Visible = true
end

-- Закрытие по кнопке
CloseBtn.MouseButton1Click:Connect(HideMenu)

-- Закрытие по ПКМ
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        HideMenu()
    end
end)

-- Анимация кнопки
CloseBtn.MouseEnter:Connect(function()
    CloseBtn.BackgroundColor3 = Colors.Red
end)
CloseBtn.MouseLeave:Connect(function()
    CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255, 0.15)
end)

-- Вкладки
local tabNames = {"Главное", "Игрок", "Мир", "Настройки"}
local TabButtons = {}

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 26)
TabBar.Position = UDim2.new(0, 0, 0, 35)
TabBar.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
TabBar.BorderSizePixel = 0
TabBar.Parent = Main

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.25, -2, 1, 0)
    btn.Position = UDim2.new((i-1) * 0.25, 0, 0, 0)
    btn.BackgroundColor3 = i == 1 and Colors.Accent or Color3.fromRGB(25, 25, 38)
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Colors.Text
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.Parent = TabBar
    table.insert(TabButtons, btn)
end

-- Страницы контента
local Pages = {}
local PageContents = {}

for i = 1, 4 do
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, -61)
    page.Position = UDim2.new(0, 0, 0, 61)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Colors.Accent
    page.CanvasSize = UDim2.new(0, 0, 0, 700)
    page.Visible = i == 1
    page.Parent = Main
    
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, 0, 0, 700)
    content.BackgroundTransparency = 1
    content.Parent = page
    
    Pages[i] = page
    PageContents[i] = content
end

-- Переключение вкладок
for i, btn in ipairs(TabButtons) do
    btn.MouseButton1Click:Connect(function()
        for j, b in ipairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
        end
        btn.BackgroundColor3 = Colors.Accent
        
        for j, page in ipairs(Pages) do
            page.Visible = j == i
        end
    end)
end

-- Функция создания кнопки
local function CreateButton(parent, y, text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -14, 0, 34)
    Btn.Position = UDim2.new(0, 7, 0, y)
    Btn.BackgroundColor3 = Colors.Secondary
    Btn.BorderSizePixel = 0
    Btn.Text = text
    Btn.TextColor3 = Colors.Text
    Btn.TextScaled = true
    Btn.Font = Enum.Font.GothamSemibold
    Btn.AutoButtonColor = false
    Btn.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Btn
    
    Btn.MouseEnter:Connect(function()
        Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end)
    Btn.MouseLeave:Connect(function()
        Btn.BackgroundColor3 = Colors.Secondary
    end)
    
    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

-- Функция создания слайдера
local function CreateSlider(parent, y, label, val, max, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -14, 0, 34)
    Frame.Position = UDim2.new(0, 7, 0, y)
    Frame.BackgroundColor3 = Colors.Secondary
    Frame.BorderSizePixel = 0
    Frame.Parent = parent
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Frame
    
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(0.45, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 8, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = label .. ": x" .. val
    Lbl.TextColor3 = Colors.TextSecondary
    Lbl.TextScaled = true
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Frame
    
    local Input = Instance.new("TextBox")
    Input.Size = UDim2.new(0.4, 0, 0.55, 0)
    Input.Position = UDim2.new(0.55, 0, 0.225, 0)
    Input.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    Input.BorderSizePixel = 0
    Input.Text = tostring(val)
    Input.TextColor3 = Colors.Text
    Input.TextScaled = true
    Input.Font = Enum.Font.Gotham
    Input.ClearTextOnFocus = false
    Input.Parent = Frame
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 3)
    InputCorner.Parent = Input
    
    Input.FocusLost:Connect(function(enter)
        if enter then
            local num = tonumber(Input.Text)
            if num and num > 0 and num <= max then
                callback(num)
                Lbl.Text = label .. ": x" .. num
            else
                Input.Text = tostring(val)
            end
        end
    end)
    
    return Lbl
end

-- Заполнение страниц
local MainContent = PageContents[1]
local yPos = 6

local ESPBtn = CreateButton(MainContent, yPos, "🎯 ESP [OFF]", function()
    Enabled.ESP = not Enabled.ESP
    ESPBtn.Text = "🎯 ESP [" .. (Enabled.ESP and "ON" or "OFF") .. "]"
    ESPBtn.BackgroundColor3 = Enabled.ESP and Colors.Green or Colors.Secondary
    if Enabled.ESP then StartESP() else StopESP() end
end)
yPos += 38

local InvisBtn = CreateButton(MainContent, yPos, "👻 Невидимость [OFF]", function()
    Enabled.Invis = not Enabled.Invis
    InvisBtn.Text = "👻 Невидимость [" .. (Enabled.Invis and "ON" or "OFF") .. "]"
    InvisBtn.BackgroundColor3 = Enabled.Invis and Colors.Green or Colors.Secondary
    ToggleInvisibility()
end)
yPos += 38

local SpeedBtn = CreateButton(MainContent, yPos, "⚡ Скорость [OFF]", function()
    Enabled.Speed = not Enabled.Speed
    SpeedBtn.Text = "⚡ Скорость [" .. (Enabled.Speed and "ON" or "OFF") .. "]"
    SpeedBtn.BackgroundColor3 = Enabled.Speed and Colors.Green or Colors.Secondary
    UpdateSpeed()
end)
yPos += 38

CreateSlider(MainContent, yPos, "Множитель скорости", Values.Speed, 10, function(v) Values.Speed = v; if Enabled.Speed then UpdateSpeed() end end)
yPos += 38

local JumpBtn = CreateButton(MainContent, yPos, "🦘 Прыжок [OFF]", function()
    Enabled.Jump = not Enabled.Jump
    JumpBtn.Text = "🦘 Прыжок [" .. (Enabled.Jump and "ON" or "OFF") .. "]"
    JumpBtn.BackgroundColor3 = Enabled.Jump and Colors.Green or Colors.Secondary
    UpdateJump()
end)
yPos += 38

CreateSlider(MainContent, yPos, "Множитель прыжка", Values.Jump, 5, function(v) Values.Jump = v; if Enabled.Jump then UpdateJump() end end)
yPos += 38

local FlyBtn = CreateButton(MainContent, yPos, "🕊️ Полёт [OFF]", function()
    Enabled.Fly = not Enabled.Fly
    FlyBtn.Text = "🕊️ Полёт [" .. (Enabled.Fly and "ON" or "OFF") .. "]"
    FlyBtn.BackgroundColor3 = Enabled.Fly and Colors.Green or Colors.Secondary
    ToggleFly()
end)
yPos += 38

local NoclipBtn = CreateButton(MainContent, yPos, "🧱 Noclip [OFF]", function()
    Enabled.Noclip = not Enabled.Noclip
    NoclipBtn.Text = "🧱 Noclip [" .. (Enabled.Noclip and "ON" or "OFF") .. "]"
    NoclipBtn.BackgroundColor3 = Enabled.Noclip and Colors.Green or Colors.Secondary
    ToggleNoclip()
end)

-- Страница Игрок
local PlayerContent = PageContents[2]
local pyPos = 6

local AntiAFKBtn = CreateButton(PlayerContent, pyPos, "⏰ Anti-AFK [OFF]", function()
    Enabled.AntiAFK = not Enabled.AntiAFK
    AntiAFKBtn.Text = "⏰ Anti-AFK [" .. (Enabled.AntiAFK and "ON" or "OFF") .. "]"
    AntiAFKBtn.BackgroundColor3 = Enabled.AntiAFK and Colors.Green or Colors.Secondary
    ToggleAntiAFK()
end)
pyPos += 38

local AutoGrabBtn = CreateButton(PlayerContent, pyPos, "🔫 Автоподбор [OFF]", function()
    Enabled.AutoGrab = not Enabled.AutoGrab
    AutoGrabBtn.Text = "🔫 Автоподбор [" .. (Enabled.AutoGrab and "ON" or "OFF") .. "]"
    AutoGrabBtn.BackgroundColor3 = Enabled.AutoGrab and Colors.Green or Colors.Secondary
    if Enabled.AutoGrab then StartAutoGrab() else StopAutoGrab() end
end)
pyPos += 38

local TeleportBtn = CreateButton(PlayerContent, pyPos, "📡 Телепорт [OFF]", function()
    Enabled.Teleport = not Enabled.Teleport
    TeleportBtn.Text = "📡 Телепорт [" .. (Enabled.Teleport and "ON" or "OFF") .. "]"
    TeleportBtn.BackgroundColor3 = Enabled.Teleport and Colors.Green or Colors.Secondary
end)

-- Страница Мир
local WorldContent = PageContents[3]
local wyPos = 6

local FullBrightBtn = CreateButton(WorldContent, wyPos, "☀️ FullBright [OFF]", function()
    Enabled.FullBright = not Enabled.FullBright
    FullBrightBtn.Text = "☀️ FullBright [" .. (Enabled.FullBright and "ON" or "OFF") .. "]"
    FullBrightBtn.BackgroundColor3 = Enabled.FullBright and Colors.Green or Colors.Secondary
    ToggleFullBright()
end)

-- Страница Настройки
local SettingsContent = PageContents[4]
local syPos = 6

local InfoFrame = Instance.new("Frame")
InfoFrame.Size = UDim2.new(1, -14, 0, 100)
InfoFrame.Position = UDim2.new(0, 7, 0, syPos)
InfoFrame.BackgroundColor3 = Colors.Secondary
InfoFrame.BorderSizePixel = 0
InfoFrame.Parent = SettingsContent

local InfoCorner = Instance.new("UICorner")
InfoCorner.CornerRadius = UDim.new(0, 4)
InfoCorner.Parent = InfoFrame

local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, -10, 1, -10)
InfoText.Position = UDim2.new(0, 5, 0, 5)
InfoText.BackgroundTransparency = 1
InfoText.Text = "🔑 УПРАВЛЕНИЕ\n\nZ - ESP | X - Невидимость\nC - Скорость | V - Прыжок\nN - Noclip | G - Телепорт\nINSERT - Скрыть/Показать\nПКМ - Закрыть меню"
InfoText.TextColor3 = Colors.TextSecondary
InfoText.TextScaled = true
InfoText.Font = Enum.Font.Gotham
InfoText.TextXAlignment = Enum.TextXAlignment.Left
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.RichText = true
InfoText.Parent = InfoFrame

-- ===== ФУНКЦИИ =====

function StartESP()
    StopESP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.4
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineTransparency = 0.3
            hl.Parent = plr.Character
            Highlights[plr] = hl
        end
    end
end

function StopESP()
    for plr, hl in pairs(Highlights) do
        pcall(function() hl:Destroy() end)
    end
    Highlights = {}
end

function ToggleInvisibility()
    local char = LocalPlayer.Character
    if not char then return end
    
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = Enabled.Invis and 1 or 0
        end
    end
end

function UpdateSpeed()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = Enabled.Speed and (16 * Values.Speed) or 16
    end
end

function UpdateJump()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.JumpPower = Enabled.Jump and (50 * Values.Jump) or 50
    end
end

function ToggleFly()
    if Connections.Fly then
        Connections.Fly:Disconnect()
        Connections.Fly = nil
    end
    
    local char = LocalPlayer.Character
    if not char then return end
    
    local hum = char:FindFirstChild("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    
    if Enabled.Fly then
        local bg = Instance.new("BodyGyro")
        bg.CFrame = root.CFrame
        bg.MaxTorque = Vector3.new(400000, 400000, 400000)
        bg.P = 3000
        bg.Parent = root
        
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(400000, 400000, 400000)
        bv.Velocity = Vector3.zero
        bv.P = 500
        bv.Parent = root
        
        hum.PlatformStand = true
        
        Connections.Fly = RunService.RenderStepped:Connect(function()
            if not Enabled.Fly or not root or not root.Parent or not bg or not bg.Parent or not bv or not bv.Parent then
                if Connections.Fly then
                    Connections.Fly:Disconnect()
                    Connections.Fly = nil
                end
                pcall(function() bg:Destroy() end)
                pcall(function() bv:Destroy() end)
                if hum and hum.Parent then
                    hum.PlatformStand = false
                end
                return
            end
            
            bg.CFrame = Camera.CFrame
            
            local move = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
            
            if move.Magnitude > 0 then
                bv.Velocity = move.Unit * Values.Fly
            else
                bv.Velocity = Vector3.zero
            end
        end)
    else
        if hum and hum.Parent then
            hum.PlatformStand = false
        end
    end
end

function ToggleNoclip()
    if Connections.Noclip then
        Connections.Noclip:Disconnect()
        Connections.Noclip = nil
    end
    
    if Enabled.Noclip then
        Connections.Noclip = RunService.Stepped:Connect(function()
            local char = LocalPlayer.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end

function ToggleAntiAFK()
    if Connections.AntiAFK then
        Connections.AntiAFK:Disconnect()
        Connections.AntiAFK = nil
    end
    
    if Enabled.AntiAFK then
        Connections.AntiAFK = RunService.RenderStepped:Connect(function()
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
            if hum then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
end

function ToggleFullBright()
    if Enabled.FullBright then
        Lighting.Brightness = 8
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(127, 127, 127)
        Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
    end
end

function StartAutoGrab()
    if Connections.AutoGrab then
        Connections.AutoGrab:Disconnect()
        Connections.AutoGrab = nil
    end
    
    Connections.AutoGrab = RunService.RenderStepped:Connect(function()
        if not Enabled.AutoGrab then return end
        
        local char = LocalPlayer.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Tool") then
                local name = obj.Name:lower()
                if name:find("gun") or name:find("sheriff") or name:find("revolver") or name:find("pistol") or name:find("rifle") then
                    if not char:FindFirstChild(obj.Name) and not LocalPlayer.Backpack:FindFirstChild(obj.Name) then
                        firetouchinterest(root, obj, 0)
                        task.wait()
                        firetouchinterest(root, obj, 1)
                    end
                end
            end
        end
    end)
end

function StopAutoGrab()
    if Connections.AutoGrab then
        Connections.AutoGrab:Disconnect()
        Connections.AutoGrab = nil
    end
end

-- ===== ГОРЯЧИЕ КЛАВИШИ =====
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    local key = input.KeyCode
    
    -- Открыть/закрыть меню по INSERT
    if key == Enum.KeyCode.Insert then
        if MenuOpen then
            HideMenu()
        else
            ShowMenu()
        end
        return
    end
    
    if not MenuOpen then return end
    
    if key == Enum.KeyCode.Z then
        Enabled.ESP = not Enabled.ESP
        ESPBtn.Text = "🎯 ESP [" .. (Enabled.ESP and "ON" or "OFF") .. "]"
        ESPBtn.BackgroundColor3 = Enabled.ESP and Colors.Green or Colors.Secondary
        if Enabled.ESP then StartESP() else StopESP() end
    elseif key == Enum.KeyCode.X then
        Enabled.Invis = not Enabled.Invis
        InvisBtn.Text = "👻 Невидимость [" .. (Enabled.Invis and "ON" or "OFF") .. "]"
        InvisBtn.BackgroundColor3 = Enabled.Invis and Colors.Green or Colors.Secondary
        ToggleInvisibility()
    elseif key == Enum.KeyCode.C then
        Enabled.Speed = not Enabled.Speed
        SpeedBtn.Text = "⚡ Скорость [" .. (Enabled.Speed and "ON" or "OFF") .. "]"
        SpeedBtn.BackgroundColor3 = Enabled.Speed and Colors.Green or Colors.Secondary
        UpdateSpeed()
    elseif key == Enum.KeyCode.V then
        Enabled.Jump = not Enabled.Jump
        JumpBtn.Text = "🦘 Прыжок [" .. (Enabled.Jump and "ON" or "OFF") .. "]"
        JumpBtn.BackgroundColor3 = Enabled.Jump and Colors.Green or Colors.Secondary
        UpdateJump()
    elseif key == Enum.KeyCode.N then
        Enabled.Noclip = not Enabled.Noclip
        NoclipBtn.Text = "🧱 Noclip [" .. (Enabled.Noclip and "ON" or "OFF") .. "]"
        NoclipBtn.BackgroundColor3 = Enabled.Noclip and Colors.Green or Colors.Secondary
        ToggleNoclip()
    elseif key == Enum.KeyCode.G then
        if Enabled.Teleport then
            local char = LocalPlayer.Character
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
                end
            end
        end
    end
end)

-- Обработка респавна
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.3)
    if Enabled.Speed then UpdateSpeed() end
    if Enabled.Jump then UpdateJump() end
    if Enabled.Invis then ToggleInvisibility() end
    if Enabled.Noclip then ToggleNoclip() end
    if Enabled.Fly then ToggleFly() end
end)

-- Отслеживание игроков для ESP
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        if Enabled.ESP and plr ~= LocalPlayer then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            hl.FillTransparency = 0.4
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineTransparency = 0.3
            hl.Parent = char
            Highlights[plr] = hl
        end
    end)
end)

Players.PlayerRemoving:Connect(function(plr)
    if Highlights[plr] then
        pcall(function() Highlights[plr]:Destroy() end)
        Highlights[plr] = nil
    end
end)

print("✅ PRO HACK MENU v4.2 - ГОТОВ К РАБОТЕ!")
print("📏 Размер: 400x450")
print("🖱️ Закрытие: ПКМ, ✕, INSERT")
print("⌨️ Клавиши: Z X C V N G")
