
--========================================
--          ANGXXL-HUB
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- Eliminar interfaz anterior
local old = PlayerGui:FindFirstChild("GUI")
if old then old:Destroy() end

-- Ventanita flotante
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Ventana principal
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(290, 300)
Frame.Position = UDim2.new(0.5, -145, 0.5, -150)
Frame.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
Frame.Parent = ScreenGui

Instance.new("UICorner", Frame).CornerRadius =
    UDim.new(0, 12)

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 42)
Title.BackgroundColor3 = Color3.fromRGB(110, 45, 180)
Title.Text = "ANGXXL-HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 19
Title.Parent = Frame

-- Sonido
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://123456789"
sound.Volume = 0.5
sound.Parent = Frame

-- Contenedor de botones
local buttons = {
    "Inicio",
    "Información del Jugador",
    "Skin del Jugador",
    "Aimbot",
    "Espiar Jugadores",
    "Velocidad"
}

local states = {}
local buttonObjects = {}

local function createButton(name, index)
    local Button = Instance.new("TextButton")
    Button.Name = name .. "Button"
    Button.Size = UDim2.new(1, -24, 0, 34)
    Button.Position = UDim2.fromOffset(12, 50 + (index-1)*39)
    Button.BackgroundColor3 = Color3.fromRGB(55, 35, 75)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 13
    Button.Font = Enum.Font.Gotham
    Button.Text = name .. " | OFF"
    Button.Parent = Frame

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 7)

    return Button
end

-- Crear botones
for i, name in ipairs(buttons) do
    states[name] = false
    buttonObjects[name] = createButton(name, i)
end

-- Opción Anclativa ON/OFF
local function toggle(name, callback)
    local button = buttonObjects[name]

    button.Activated:Connect(function()
        states[name] = not states[name]

        button.Text = name ..
            (states[name] and " | ✔ ON" or " | ✖ OFF")

        sound:Play()

        if callback then
            callback(states[name])
        end
    end)
end

-- Inicio
toggle("Inicio", function(enabled)
    print("ANGXXL-HUB:", enabled and "Activado" or "Desactivado")
end)

-- Información del jugador
toggle("Información del Jugador", function(enabled)
    if not enabled then return end

    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    print("----- INFORMACIÓN -----")
    print("Nombre:", player.Name)
    print("Nombre visible:", player.DisplayName)
    print("Salud:", humanoid and humanoid.Health or "No disponible")
    print("Usuario ID:", player.UserId)
end)

-- Skin del jugador
toggle("Skin del Jugador", function(enabled)
    if not enabled then return end

    local character = player.Character
    if character then
        print("Skin actual:")
        for _, item in ipairs(character:GetChildren()) do
            print(item.Name, item.ClassName)
        end
    end
end)

-- Aimbot
toggle("Aimbot", function(enabled)
    print("Aimbot:", enabled and "ON" or "OFF")
    print("Función de asistencia pendiente.")
end)

-- Espiar jugadores
toggle("Espiar Jugadores", function(enabled)
    print("Marcadores:", enabled and "ON" or "OFF")
    print("ESP específico pendiente.")
end)

-- Velocidad
toggle("Velocidad", function(enabled)
    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = enabled and 80 or 16
    end
end)

-- Animación de entrada
Frame.Size = UDim2.fromOffset(0, 0)

TweenService:Create(
    Frame,
    TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {Size = UDim2.fromOffset(290, 300)}
):Play()

print("ANGXXL-HUB ejecutado correctamente.")
