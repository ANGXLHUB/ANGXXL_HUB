
--====================================
--       ANGXXL-HUB
--====================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- Eliminar interfaz anterior
local old = PlayerGui:FindFirstChild("GUI")
if old then
    old:Destroy()
end

-- Interfaz
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Ventana principal
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(280, 260)
Frame.Position = UDim2.new(0.5, -140, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Frame

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(110, 45, 180)
Title.Text = "ANGXXL-HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

-- Sonido
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://123456789"
sound.Volume = 0.5
sound.Parent = Frame

-- Crear botones
local buttons = {
    "Inicio",
    "Información del Jugador",
    "Skin del Jugador",
    "Aimbot",
    "Espiar Jugadores"
}

local function createButton(text, index)
    local Button = Instance.new("TextButton")
    Button.Name = text .. "Button"
    Button.Size = UDim2.fromOffset(250, 32)
    Button.Position = UDim2.fromOffset(15, 50 + (index - 1) * 39)
    Button.BackgroundColor3 = Color3.fromRGB(55, 35, 75)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 13
    Button.Font = Enum.Font.Gotham
    Button.Text = text
    Button.Parent = Frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 7)
    corner.Parent = Button

    return Button
end

local createdButtons = {}

for i, name in ipairs(buttons) do
    createdButtons[name] = createButton(name, i)
end

-- Inicio
createdButtons["Inicio"].Activated:Connect(function()
    sound:Play()
    print("Bienvenido a ANGXXL-HUB")
end)

-- Información del jugador
createdButtons["Información del Jugador"].Activated:Connect(function()
    sound:Play()

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    local health = humanoid and humanoid.Health or 0

    print("---- INFORMACIÓN ----")
    print("Nombre: " .. player.Name)
    print("DisplayName: " .. player.DisplayName)
    print("Vida: " .. health)
    print("Usuario: " .. player.UserId)
end)

-- Skin del jugador
createdButtons["Skin del Jugador"].Activated:Connect(function()
    sound:Play()
    print("Información de apariencia:")
    print("Nombre visual: " .. player.DisplayName)
end)

-- Aimbot: no implementado
createdButtons["Aimbot"].Activated:Connect(function()
    sound:Play()
    print("Función no implementada.")
end)

-- Espiar jugadores: no implementado
createdButtons["Espiar Jugadores"].Activated:Connect(function()
    sound:Play()
    print("Función no implementada.")
end)

print("ANGXXL-HUB ejecutado correctamente.")
