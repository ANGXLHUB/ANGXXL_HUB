
--========================================
--             ANGXXL-HUB
--                VERSION 1.0
--========================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

-- CONFIGURACION
local Speed = 16
local ShowPlayers = true

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANGXXL-HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 230, 0, 160)
Frame.Position = UDim2.new(0.5, -115, 0.5, -80)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(120, 0, 180)
Title.Text = "ANGXXL-HUB"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 20
Title.Parent = Frame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1, 0, 0, 30)
SpeedLabel.Position = UDim2.new(0, 0, 0, 45)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextColor3 = Color3.new(1,1,1)
SpeedLabel.Text = "Velocidad: " .. Speed
SpeedLabel.Parent = Frame

local function UpdateSpeed()
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = Speed
    end

    SpeedLabel.Text = "Velocidad: " .. Speed
end

local function CreateButton(text, position, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 90, 0, 35)
    Button.Position = position
    Button.BackgroundColor3 = Color3.fromRGB(90, 30, 130)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = text
    Button.Parent = Frame
    Button.MouseButton1Click:Connect(callback)
end

CreateButton("+ SPEED", UDim2.new(0, 15, 0, 90), function()
    Speed = math.min(50, Speed + 2)
    UpdateSpeed()
end)

CreateButton("- SPEED", UDim2.new(0, 125, 0, 90), function()
    Speed = math.max(16, Speed - 2)
    UpdateSpeed()
end)

-- CONTROLES DE TECLADO
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.X then
        Speed = math.min(50, Speed + 2)
        UpdateSpeed()
    elseif input.KeyCode == Enum.KeyCode.Z then
        Speed = math.max(16, Speed - 2)
        UpdateSpeed()
    end
end)

-- RESTAURAR VELOCIDAD AL REAPARECER
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    UpdateSpeed()
end)

print("ANGXXL-HUB cargado correctamente")
