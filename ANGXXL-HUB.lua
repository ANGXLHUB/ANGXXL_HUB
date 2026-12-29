
--========================================
--          ANGXXL-HUB V4.2
--========================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- LIMPIEZA
local old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if old then old:Destroy() end

pcall(function()
    RunService:UnbindFromRenderStep("ANGXXL_FPS")
end)

local Settings = {
    FullBright = false,
    AntiLag = false,
    FPS = true
}

-- CONFIGURACIÓN ORIGINAL
local original = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows
}

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ANGXXL-HUB"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(320, 390)
main.Position = UDim2.new(0.5, -160, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(135, 65, 210)
stroke.Thickness = 2
stroke.Parent = main

-- TÍTULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 48)
title.BackgroundColor3 = Color3.fromRGB(90, 40, 150)
title.Text = "ANGXXL-HUB V4.2"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = main

Instance.new("UICorner", title)

-- FPS
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Position = UDim2.fromOffset(15, 58)
fpsLabel.Size = UDim2.new(1, -30, 0, 28)
fpsLabel.BackgroundTransparency = 1
fpsLabel.TextColor3 = Color3.fromRGB(210,190,255)
fpsLabel.Text = "FPS: Calculando..."
fpsLabel.TextSize = 15
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.Parent = main

-- ESTADO
local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(15, 85)
status.Size = UDim2.new(1, -30, 0, 25)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(170,170,170)
status.Text = "Estado: Listo"
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.Parent = main

-- BOTONES
local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(15, y)
    button.Size = UDim2.new(1, -30, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(65, 35, 100)
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name .. ": OFF"
    button.AutoButtonColor = true
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and ": ON" or ": OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(115, 55, 175)
            or Color3.fromRGB(65, 35, 100)

        callback(active)
    end)

    return button
end

-- FPS EN TIEMPO REAL
local frames = 0
local elapsed = 0

RunService:BindToRenderStep(
    "ANGXXL_FPS",
    Enum.RenderPriority.Last.Value,
    function(dt)
        frames += 1
        elapsed += dt

        if elapsed >= 1 then
            if Settings.FPS then
                fpsLabel.Text = "FPS: " .. frames
            end

            frames = 0
            elapsed = 0
        end
    end
)

-- FULL BRIGHT
createButton("FULL BRIGHT", 120, function(active)
    Settings.FullBright = active

    if active then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        status.Text = "Estado: Full Bright activo"
    else
        Lighting.Brightness = original.Brightness
        Lighting.ClockTime = original.ClockTime
        Lighting.GlobalShadows = original.GlobalShadows
        status.Text = "Estado: Iluminación restaurada"
    end
end)

-- ANTI LAG LOCAL
local savedEffects = {}

local function setEffects(active)
    if active then
        table.clear(savedEffects)

        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter")
            or obj:IsA("Trail")
            or obj:IsA("Beam")
            or obj:IsA("Smoke")
            or obj:IsA("Fire")
            or obj:IsA("Sparkles") then

                savedEffects[obj] = obj.Enabled
                obj.Enabled = false
            end
        end
    else
        for obj, wasEnabled in pairs(savedEffects) do
            if obj and obj.Parent then
                obj.Enabled = wasEnabled
            end
        end

        table.clear(savedEffects)
    end
end

createButton("ANTI-LAG MOBILE", 170, function(active)
    Settings.AntiLag = active
    setEffects(active)

    status.Text = active
        and "Estado: Efectos visuales reducidos"
        or "Estado: Efectos restaurados"
end)

-- INFORMACIÓN
createButton("INFORMACIÓN", 220, function()
    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    status.Text = "Jugador: " .. Player.Name
    fpsLabel.Text = "Nivel: " ..
        (humanoid and tostring(math.floor(humanoid.Health)) .. " HP"
        or "Sin personaje")
end)

-- FPS ON/OFF
createButton("MOSTRAR FPS", 270, function(active)
    Settings.FPS = active
    fpsLabel.Visible = active

    status.Text = active
        and "Estado: FPS activados"
        or "Estado: FPS ocultos"
end)

-- MINIMIZAR
local minimized = false

local minimize = Instance.new("TextButton")
minimize.Position = UDim2.new(1, -42, 0, 5)
minimize.Size = UDim2.fromOffset(32, 32)
minimize.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.TextSize = 22
minimize.Parent = main

Instance.new("UICorner", minimize)

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _, obj in ipairs(main:GetChildren()) do
        if obj ~= title and obj ~= minimize
        and not obj:IsA("UICorner")
        and not obj:IsA("UIStroke") then
            obj.Visible = not minimized
        end
    end

    main.Size = minimized
        and UDim2.fromOffset(320, 48)
        or UDim2.fromOffset(320, 390)

    minimize.Text = minimized and "+" or "-"
end)

-- ARRASTRAR VENTANA
local dragging = false
local dragStart
local startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("ANGXXL-HUB V4.2 iniciado")
