
--========================================
--          ANGXXL-HUB V4.1
--========================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Evitar duplicados
local old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if old then old:Destroy() end

local Settings = {
    FullBright = false,
    AntiLag = false,
    FPS = true
}

local gui = Instance.new("ScreenGui")
gui.Name = "ANGXXL-HUB"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(310, 350)
main.Position = UDim2.new(0.5, -155, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(90, 40, 150)
title.Text = "ANGXXL-HUB V4.1"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = main

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Position = UDim2.fromOffset(15, 55)
fpsLabel.Size = UDim2.new(1, -30, 0, 30)
fpsLabel.BackgroundTransparency = 1
fpsLabel.TextColor3 = Color3.new(1,1,1)
fpsLabel.Text = "FPS: Calculando..."
fpsLabel.Parent = main

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(15, y)
    button.Size = UDim2.new(1, -30, 0, 38)
    button.BackgroundColor3 = Color3.fromRGB(65, 35, 100)
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name .. ": OFF"
    button.Parent = main

    Instance.new("UICorner", button)

    local active = false
    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and ": ON" or ": OFF")
        callback(active)
    end)
end

-- FPS
local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt

    if elapsed >= 1 then
        if Settings.FPS then
            fpsLabel.Text = "FPS: " .. frames
        end
        frames = 0
        elapsed = 0
    end
end)

-- FULL BRIGHT
local original = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    GlobalShadows = Lighting.GlobalShadows
}

createButton("FULL BRIGHT", 100, function(active)
    Settings.FullBright = active

    if active then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = original.Brightness
        Lighting.ClockTime = original.ClockTime
        Lighting.GlobalShadows = original.GlobalShadows
    end
end)

-- ANTI LAG LOCAL
createButton("ANTI-LAG MOBILE", 150, function(active)
    Settings.AntiLag = active

    -- No modifica configuraciones globales
    -- ni elimina objetos del mapa.
    if active then
        fpsLabel.Text = "ANTI-LAG ACTIVADO"
    else
        fpsLabel.Text = "FPS: Calculando..."
    end
end)

-- INFORMACIÓN
createButton("INFORMACIÓN", 200, function()
    fpsLabel.Text = "Jugador: " .. Player.Name
end)

-- GUARDADO DE CONFIGURACIÓN
createButton("AUTO GUARDADO", 250, function(active)
    if active then
        fpsLabel.Text = "Guardado local no disponible"
    else
        fpsLabel.Text = "Auto Guardado OFF"
    end
end)

print("ANGXXL-HUB V4.1 iniciado")
