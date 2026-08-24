-- XONE Hub | Rivals Ultimate Edition for Delta
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

-- Конфигурация параметров
getgenv().XoneConfig = {
    -- Combat / Aimbot
    Aimbot = false,
    AimPart = "Head",
    KillAll = false,
    WallShot = false,
    
    -- ESP Customization
    ESP = false,
    BoxESP = true,
    NameESP = true,
    HealthESP = true,
    ESPColor = Color3.fromRGB(255, 30, 30),
    
    -- Movement
    Fly = false,
    FlySpeed = 50,
    NoClip = false,
    
    -- Misc / Settings
    BlackSky = false,
    Optimization = false,
    
    -- SkinChanger / Inventory
    SkinChanger = false,
    SelectedWeapon = "Assault Rifle",
    SkinStyle = "Gold"
}

-- Удаляем старое меню при перезапуске
pcall(function()
    if game.CoreGui:FindFirstChild("XONE_Rivals_Ultimate") then
        game.CoreGui.XONE_Rivals_Ultimate:Destroy()
    end
end)

-- Создание главного интерфейса (XONE Style)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XONE_Rivals_Ultimate"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderColor3 = Color3.fromRGB(140, 0, 0)
MainFrame.BorderSizePixel = 1
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -210)
MainFrame.Size = UDim2.new(0, 620, 0, 420)
MainFrame.Active = true
MainFrame.Draggable = true

-- Шапка
local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(25, 18, 18)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local Logo = Instance.new("TextLabel")
Logo.Parent = TopBar
Logo.BackgroundTransparency = 1
Logo.Position = UDim2.new(0, 10, 0, 0)
Logo.Size = UDim2.new(0, 80, 1, 0)
Logo.Font = Enum.Font.SourceSansBold
Logo.Text = "XONE"
Logo.TextColor3 = Color3.fromRGB(230, 30, 30)
Logo.TextSize = 20

local TabsHolder = Instance.new("Frame")
TabsHolder.Parent = TopBar
TabsHolder.BackgroundTransparency = 1
TabsHolder.Position = UDim2.new(0, 95, 0, 0)
TabsHolder.Size = UDim2.new(0, 500, 1, 0)

local function createTabBtn(name, posx, width)
    local btn = Instance.new("TextButton")
    btn.Parent = TabsHolder
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, posx, 0, 0)
    btn.Size = UDim2.new(0, width, 1, 0)
    btn.Font = Enum.Font.SourceSans
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.TextSize = 13
    return btn
end

local TabCombat = createTabBtn("Combat", 0, 65)
local TabVis = createTabBtn("Визуал", 70, 65)
local TabMisc = createTabBtn("Разное", 140, 65)
local TabInv = createTabBtn("Инвентарь", 210, 80)
local TabSet = createTabBtn("Настройки", 295, 80)

local Container = Instance.new("Frame")
Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0, 10, 0, 45)
Container.Size = UDim2.new(1, -20, 1, -55)

local function createPage()
    local page = Instance.new("ScrollingFrame")
    page.Parent = Container
    page.BackgroundTransparency = 1
    page.Size = UDim2.new(1, 0, 1, 0)
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 1.6, 0)
    page.ScrollBarThickness = 3
    return page
end

local PageCombat = createPage()
local PageVis = createPage()
local PageMisc = createPage()
local PageInv = createPage()
local PageSet = createPage()

PageCombat.Visible = true

local function switchPage(p)
    PageCombat.Visible = false
    PageVis.Visible = false
    PageMisc.Visible = false
    PageInv.Visible = false
    PageSet.Visible = false
    p.Visible = true
end

TabCombat.MouseButton1Click:Connect(function() switchPage(PageCombat) end)
TabVis.MouseButton1Click:Connect(function() switchPage(PageVis) end)
TabMisc.MouseButton1Click:Connect(function() switchPage(PageMisc) end)
TabInv.MouseButton1Click:Connect(function() switchPage(PageInv) end)
TabSet.MouseButton1Click:Connect(function() switchPage(PageSet) end)

local function addToggle(page, text, callback, x, y)
    local btn = Instance.new("TextButton")
    btn.Parent = page
    btn.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    btn.BorderColor3 = Color3.fromRGB(50, 50, 50)
    btn.Position = UDim2.new(0, x, 0, y)
    btn.Size = UDim2.new(0, 280, 0, 30)
    btn.Font = Enum.Font.SourceSans
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left

    local indicator = Instance.new("Frame")
    indicator.Parent = btn
    indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    indicator.BorderSizePixel = 0
    indicator.Position = UDim2.new(1, -25, 0.5, -8)
    indicator.Size = UDim2.new(0, 18, 0, 16)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            indicator.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
        else
            indicator.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end
        callback(state)
    end)
end

-- НАПОЛНЕНИЕ ВКЛАДОК
addToggle(PageCombat, "Aimbot (Автоприцел)", function(v) getgenv().XoneConfig.Aimbot = v end, 10, 10)
addToggle(PageCombat, "Kill All (Убить всех)", function(v) getgenv().XoneConfig.KillAll = v end, 10, 50)
addToggle(PageCombat, "WallShot (Стрельба сквозь стены)", function(v) getgenv().XoneConfig.WallShot = v end, 10, 90)

addToggle(PageVis, "Включить ESP (Боксы)", function(v) getgenv().XoneConfig.ESP = v end, 10, 10)
addToggle(PageVis, "Отображать Ники (Name ESP)", function(v) getgenv().XoneConfig.NameESP = v end, 10, 50)
addToggle(PageVis, "Отображать ХП (Health ESP)", function(v) getgenv().XoneConfig.HealthESP = v end, 10, 90)

addToggle(PageMisc, "Fly (Полет WASD)", function(v) getgenv().XoneConfig.Fly = v end, 10, 10)
addToggle(PageMisc, "No Clip (Сквозь стены)", function(v) getgenv().XoneConfig.NoClip = v end, 10, 50)

-- SkinChanger в Инвентаре
local skinLabel = Instance.new("TextLabel")
skinLabel.Parent = PageInv
skinLabel.BackgroundTransparency = 1
skinLabel.Position = UDim2.new(0, 10, 0, 10)
skinLabel.Size = UDim2.new(0, 280, 0, 25)
skinLabel.Font = Enum.Font.SourceSansBold
skinLabel.Text = "Skin Changer / Unlock All"
skinLabel.TextColor3 = Color3.fromRGB(220, 30, 30)
skinLabel.TextSize = 14
skinLabel.TextXAlignment = Enum.TextXAlignment.Left

addToggle(PageInv, "Разблокировать все скины (SkinChanger)", function(v)
    getgenv().XoneConfig.SkinChanger = v
    if v then
        task.spawn(function()
            while getgenv().XoneConfig.SkinChanger do
                task.wait(1)
                pcall(function()
                    if LocalPlayer.Character then
                        for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                            if tool:IsA("Tool") then
                                for _, part in pairs(tool:GetDescendants()) do
                                    if part:IsA("BasePart") then
                                        part.Color = Color3.fromRGB(255, 215, 0)
                                        part.Material = Enum.Material.Neon
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end)
    end
end, 10, 45)

-- Настройки и Оптимизация
addToggle(PageSet, "Черное небо (Black Sky)", function(v)
    getgenv().XoneConfig.BlackSky = v
    if v then
        Lighting.ClockTime = 0
        Lighting.Brightness = 0
        Lighting.GlobalShadows = false
    else
        Lighting.ClockTime = 14
        Lighting.Brightness = 2
        Lighting.GlobalShadows = true
    end
end, 10, 10)

addToggle(PageSet, "Оптимизация (Повышение FPS)", function(v)
    getgenv().XoneConfig.Optimization = v
    if v then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") then obj.Material = Enum.Material.SmoothPlastic end
            if obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency = 1 end
        end
    end
end, 10, 50)

-- РЕНДЕР КАСТОМИЗИРУЕМОГО ESP
local espDrawings = {}
RunService.RenderStepped:Connect(function()
    pcall(function()
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                if not espDrawings[plr] then
                    local box = Drawing.new("Square")
                    box.Visible = false
                    box.Color = getgenv().XoneConfig.ESPColor
                    box.Thickness = 1.5
                    box.Filled = false
                    
                    local name = Drawing.new("Text")
                    name.Visible = false
                    name.Center = true
                    name.Outline = true
                    name.Color = Color3.fromRGB(255, 255, 255)
                    name.Size = 13
                    
                    espDrawings[plr] = {Box = box, Name = name}
                end
                
                local d = espDrawings[plr]
                local char = plr.Character
                if getgenv().XoneConfig.ESP and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
                    local hrp = char.HumanoidRootPart
                    local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    
                    if onScreen then
                        local head = char:FindFirstChild("Head")
                        local rootPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                        local headPos = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0)) or vector
                        
                        local height = math.abs(headPos.Y - rootPos.Y)
                        local width = height / 2
                        
                        -- Боксы
                        d.Box.Size = Vector2.new(width, height)
                        d.Box.Position = Vector2.new(vector.X - width / 2, headPos.Y)
                        d.Box.Visible = true
                        
                        -- Кастомизация Ников и HP
                        local infoText = ""
                        if getgenv().XoneConfig.NameESP then infoText = infoText .. plr.Name end
                        if getgenv().XoneConfig.HealthESP then infoText = infoText .. " [" .. math.floor(char.Humanoid.Health) .. " HP]" end
                        
                        if infoText ~= "" then
                            d.Name.Text = infoText
                            d.Name.Position = Vector2.new(vector.X, headPos.Y - 18)
                            d.Name.Visible = true
                        else
                            d.Name.Visible = false
                        end
                    else
                        d.Box.Visible = false
                        d.Name.Visible = false
                    end
                else
                    d.Box.Visible = false
                    d.Name.Visible = false
                end
            end
        end
    end)
end)

-- КОМБАТ ФУНКЦИИ (Aimbot, KillAll, WallShot, NoClip)
RunService.RenderStepped:Connect(function()
    pcall(function()
        if getgenv().XoneConfig.Aimbot then
            local target = nil
            local minDist = math.huge
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    local part = plr.Character:FindFirstChild(getgenv().XoneConfig.AimPart) or plr.Character.HumanoidRootPart
                    local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if dist < minDist then
                            minDist = dist
                            target = part
                        end
                    end
                end
            end
            if target then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            end
        end
        
        if getgenv().XoneConfig.KillAll then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
                    plr.Character.Humanoid.Health = 0
                end
            end
        end
        
        if (getgenv().XoneConfig.WallShot or getgenv().XoneConfig.NoClip) and LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end)

-- РАБОЧИЙ ПОЛЕТ (FLY)
local bodyVel, bodyGyro
RunService.Stepped:Connect(function()
    pcall(function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        
        if getgenv().XoneConfig.Fly and hrp and hum then
            hum.PlatformStand = true
            if not bodyVel then
                bodyVel = Instance.new("BodyVelocity", hrp)
                bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            end
            if not bodyGyro then
                bodyGyro = Instance.new("BodyGyro", hrp)
                bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            end
            
            local moveDir = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
            
            bodyVel.Velocity = moveDir * getgenv().XoneConfig.FlySpeed
            bodyGyro.CFrame = Camera.CFrame
        else
            if bodyVel then bodyVel:Destroy() bodyVel = nil end
            if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
            if hum then hum.PlatformStand = false end
        end
    end)
end)

