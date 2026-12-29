
--========================================
--              ANGXXL-HUB
--                 VERSION 3.0
--========================================

local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if Old then Old:Destroy() end

local Purple = Color3.fromRGB(145, 65, 210)
local Dark = Color3.fromRGB(20, 20, 27)
local Panel = Color3.fromRGB(30, 30, 40)
local White = Color3.fromRGB(245,245,245)

local Gui = Instance.new("ScreenGui")
Gui.Name = "ANGXXL-HUB"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame", Gui)
Main.Size = UDim2.new(0, 570, 0, 360)
Main.Position = UDim2.new(0.5, -285, 0.5, -180)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0

local Corner = Instance.new("UICorner", Main)
Corner.CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Purple
Title.Text = "ANGXXL-HUB  |  V3.0"
Title.TextColor3 = White
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20

local Side = Instance.new("Frame", Main)
Side.Position = UDim2.new(0, 0, 0, 45)
Side.Size = UDim2.new(0, 135, 1, -45)
Side.BackgroundColor3 = Color3.fromRGB(25,25,33)
Side.BorderSizePixel = 0

local Content = Instance.new("Frame", Main)
Content.Position = UDim2.new(0, 145, 0, 55)
Content.Size = UDim2.new(1, -155, 1, -65)
Content.BackgroundTransparency = 1

local function Label(text, y)
    local L = Instance.new("TextLabel", Content)
    L.Size = UDim2.new(1, -10, 0, 35)
    L.Position = UDim2.new(0, 5, 0, y)
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = White
    L.Font = Enum.Font.Gotham
    L.TextSize = 14
    L.TextXAlignment = Enum.TextXAlignment.Left
    return L
end

local function Button(text, y, callback)
    local B = Instance.new("TextButton", Side)
    B.Size = UDim2.new(1, -15, 0, 38)
    B.Position = UDim2.new(0, 7, 0, y)
    B.BackgroundColor3 = Panel
    B.Text = text
    B.TextColor3 = White
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    B.Parent = Side
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 7)
    B.MouseButton1Click:Connect(callback)
end

local function Clear()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            v:Destroy()
        end
    end
end

local function Home()
    Clear()
    Label("INFORMACIÓN DEL JUGADOR", 5)
    Label("Nombre: "..Player.Name, 50)
    Label("Display Name: "..Player.DisplayName, 90)
    Label("User ID: "..Player.UserId, 130)

    local Ping = "No disponible"
    pcall(function()
        Ping = tostring(math.floor(
            Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        )).." ms"
    end)

    Label("Ping / Señal: "..Ping, 170)
    Label("Skin: apariencia actual del personaje", 210)
    Label("ANGXXL-HUB V3.0", 260)
end

local function Movement()
    Clear()
    Label("CONFIGURACIÓN DE MOVIMIENTO", 5)
    Label("Velocidad del personaje", 55)

    local Speed = Instance.new("TextBox", Content)
    Speed.Size = UDim2.new(0, 180, 0, 40)
    Speed.Position = UDim2.new(0, 5, 0, 100)
    Speed.BackgroundColor3 = Panel
    Speed.TextColor3 = White
    Speed.PlaceholderText = "Valor de velocidad"
    Speed.Text = "16"
    Speed.Font = Enum.Font.Gotham
    Speed.TextSize = 15

    local Apply = Instance.new("TextButton", Content)
    Apply.Size = UDim2.new(0, 180, 0, 40)
    Apply.Position = UDim2.new(0, 5, 0, 150)
    Apply.BackgroundColor3 = Purple
    Apply.Text = "APLICAR"
    Apply.TextColor3 = White
    Apply.Font = Enum.Font.GothamBold
    Apply.TextSize = 14

    Apply.MouseButton1Click:Connect(function()
        local Character = Player.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local Value = tonumber(Speed.Text)

        if Humanoid and Value then
            Humanoid.WalkSpeed = math.clamp(Value, 0, 100)
        end
    end)
end

local function ESP()
    Clear()
    Label("ESP / JUGADORES", 5)
    Label("Información de jugadores", 50)

    local Y = 95
    for _,p in ipairs(Players:GetPlayers()) do
        Label(p.DisplayName.."  (@"..p.Name..")", Y)
        Y = Y + 32
    end
end

local function Settings()
    Clear()
    Label("AJUSTES", 5)
    Label("ANGXXL-HUB V3.0", 55)
    Label("Diseño: PC / Desktop", 95)
    Label("Tema: Morado oscuro", 135)
    Label("Creador: ANGXXL", 175)
end

Button("⌂  INICIO", 15, Home)
Button("⚡  MOVIMIENTO", 60, Movement)
Button("👁  ESP", 105, ESP)
Button("⚙  AJUSTES", 150, Settings)

local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0, 30, 0, 30)
Close.Position = UDim2.new(1, -37, 0, 7)
Close.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
Close.Text = "X"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- MOVER VENTANA CON EL MOUSE
local Dragging = false
local DragStart, StartPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = input.Position
        StartPos = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = input.Position - DragStart
        Main.Position = UDim2.new(
            StartPos.X.Scale,
            StartPos.X.Offset + Delta.X,
            StartPos.Y.Scale,
            StartPos.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

Home()

print("ANGXXL-HUB V3.0 cargado")
