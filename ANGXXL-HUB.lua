--========================================
--              ANGXXL-HUB
--                 VERSION 2.1
--========================================

local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Evitar interfaces duplicadas
local OldGui = PlayerGui:FindFirstChild("ANGXXL-HUB")
if OldGui then
    OldGui:Destroy()
end

-- GUI PRINCIPAL
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANGXXL-HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 250, 0, 160)
Frame.Position = UDim2.new(0.5, -125, 0.5, -80)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Frame

-- TITULO
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(120, 0, 180)
Title.Text = "ANGXXL-HUB V2.1"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = Title

-- TEXTO
local Info = Instance.new("TextLabel")
Info.Size = UDim2.new(1, -20, 0, 50)
Info.Position = UDim2.new(0, 10, 0, 55)
Info.BackgroundTransparency = 1
Info.Text = "ANGXXL-HUB cargado correctamente"
Info.TextColor3 = Color3.new(1, 1, 1)
Info.TextSize = 14
Info.Font = Enum.Font.Gotham
Info.TextWrapped = true
Info.Parent = Frame

-- BOTON CERRAR
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 90, 0, 35)
Close.Position = UDim2.new(0.5, -45, 1, -45)
Close.BackgroundColor3 = Color3.fromRGB(150, 35, 45)
Close.Text = "CERRAR"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 14
Close.Font = Enum.Font.GothamBold
Close.Parent = Frame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 7)
CloseCorner.Parent = Close

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

print("ANGXXL-HUB V2.1 cargado")