
--========================================
--              ANGXXL-HUB
--                 VERSION 4.0
--========================================

local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if Old then Old:Destroy() end

-- COLORES
local Purple = Color3.fromRGB(145, 65, 210)
local Dark = Color3.fromRGB(17, 17, 24)
local Panel = Color3.fromRGB(27, 27, 38)
local White = Color3.fromRGB(245, 245, 250)
local Gray = Color3.fromRGB(160, 160, 175)

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ANGXXL-HUB"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 100
Gui.Parent = PlayerGui

-- FUNCIONES VISUALES
local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function Tween(obj, properties, duration)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(duration, Enum.EasingStyle.Quint,
            Enum.EasingDirection.Out),
        properties
    )
    t:Play()
    return t
end

local function CreateLabel(parent, text, position, size, fontSize)
    local L = Instance.new("TextLabel")
    L.Parent = parent
    L.Position = position
    L.Size = size
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = White
    L.Font = Enum.Font.Gotham
    L.TextSize = fontSize or 14
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.TextWrapped = true
    return L
end

-- VENTANA PRINCIPAL
local Main = Instance.new("Frame")
Main.Parent = Gui
Main.Size = UDim2.fromOffset(570, 360)
Main.Position = UDim2.new(0.5, -285, 0.5, -180)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Visible = false
Main.ClipsDescendants = true
Corner(Main, 13)

-- ESCALA PARA PANTALLAS PEQUEÑAS
local Scale = Instance.new("UIScale")
Scale.Parent = Main

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    Scale.Scale = math.min(
        1,
        viewport.X / 600,
        viewport.Y / 390
    )
end

UpdateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(UpdateScale)
end

-- BARRA SUPERIOR
local Header = Instance.new("Frame")
Header.Parent = Main
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Purple
Header.BorderSizePixel = 0

CreateLabel(
    Header,
    "ANGXXL-HUB  |  V4.0",
    UDim2.fromOffset(16, 0),
    UDim2.new(1, -100, 1, 0),
    19
).Font = Enum.Font.GothamBold

-- CERRAR / MINIMIZAR
local Close = Instance.new("TextButton")
Close.Parent = Header
Close.Size = UDim2.fromOffset(32, 30)
Close.Position = UDim2.new(1, -40, 0, 7)
Close.BackgroundColor3 = Color3.fromRGB(190, 50, 65)
Close.Text = "X"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Corner(Close, 7)

-- BARRA LATERAL
local Side = Instance.new("Frame")
Side.Parent = Main
Side.Position = UDim2.fromOffset(0, 45)
Side.Size = UDim2.new(0, 145, 1, -45)
Side.BackgroundColor3 = Color3.fromRGB(22, 22, 31)
Side.BorderSizePixel = 0

-- CONTENIDO CON SCROLL
local Content = Instance.new("ScrollingFrame")
Content.Parent = Main
Content.Position = UDim2.fromOffset(155, 55)
Content.Size = UDim2.new(1, -165, 1, -65)
Content.BackgroundColor3 = Panel
Content.BackgroundTransparency = 0
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Purple
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Corner(Content, 9)

local Padding = Instance.new("UIPadding")
Padding.Parent = Content
Padding.PaddingTop = UDim.new(0, 12)
Padding.PaddingLeft = UDim.new(0, 12)
Padding.PaddingRight = UDim.new(0, 12)
Padding.PaddingBottom = UDim.new(0, 12)

local Layout = Instance.new("UIListLayout")
Layout.Parent = Content
Layout.Padding = UDim.new(0, 9)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.fromOffset(
        0,
        Layout.AbsoluteContentSize.Y + 25
    )
end)

-- LIMPIAR PÁGINA
local function Clear()
    for _, item in ipairs(Content:GetChildren()) do
        if item ~= Layout and item ~= Padding then
            item:Destroy()
        end
    end
end

local function Section(text)
    local L = Instance.new("TextLabel")
    L.Parent = Content
    L.Size = UDim2.new(1, 0, 0, 32)
    L.BackgroundTransparency = 1
    L.Text = text
    L.TextColor3 = White
    L.Font = Enum.Font.GothamBold
    L.TextSize = 17
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.LayoutOrder = #Content:GetChildren()
    return L
end

local function Info(text)
    local L = Instance.new("TextLabel")
    L.Parent = Content
    L.Size = UDim2.new(1, 0, 0, 32)
    L.BackgroundColor3 = Dark
    L.Text = "   " .. text
    L.TextColor3 = Gray
    L.Font = Enum.Font.Gotham
    L.TextSize = 13
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.LayoutOrder = #Content:GetChildren()
    Corner(L, 6)
    return L
end

local function ActionButton(text, callback)
    local B = Instance.new("TextButton")
    B.Parent = Content
    B.Size = UDim2.new(1, 0, 0, 38)
    B.BackgroundColor3 = Purple
    B.Text = text
    B.TextColor3 = White
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    B.LayoutOrder = #Content:GetChildren()
    Corner(B, 7)

    B.MouseButton1Click:Connect(callback)
    return B
end

-- INICIO
local function Home()
    Clear()

    Section("INFORMACIÓN DEL JUGADOR")

    Info("Nombre: " .. Player.Name)
    Info("Display Name: " .. Player.DisplayName)
    Info("User ID: " .. Player.UserId)

    local Ping = "No disponible"

    pcall(function()
        Ping = math.floor(
            Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        ) .. " ms"
    end)

    Info("Ping / Señal: " .. Ping)

    local Character = Player.Character
    Info("Personaje: " ..
        (Character and Character.Name or "No disponible"))

    Section("INFORMACIÓN DEL HUB")
    Info("ANGXXL-HUB")
    Info("Versión: 4.0")
    Info("Interfaz: Desktop / Mobile")
    Info("Tema: Purple Dark")
end

-- MOVIMIENTO
local function Movement()
    Clear()

    Section("CONFIGURACIÓN DE MOVIMIENTO")
    Info("Ajusta la velocidad de tu personaje.")

    local Speed = Instance.new("TextBox")
    Speed.Parent = Content
    Speed.Size = UDim2.new(1, 0, 0, 40)
    Speed.BackgroundColor3 = Dark
    Speed.TextColor3 = White
    Speed.PlaceholderText = "Escribe un valor"
    Speed.PlaceholderColor3 = Gray
    Speed.Text = "16"
    Speed.Font = Enum.Font.Gotham
    Speed.TextSize = 15
    Speed.LayoutOrder = 10
    Corner(Speed, 7)

    ActionButton("APLICAR VELOCIDAD", function()
        local Character = Player.Character
        local Humanoid = Character and
            Character:FindFirstChildOfClass("Humanoid")

        local Value = tonumber(Speed.Text)

        if Humanoid and Value then
            Humanoid.WalkSpeed = math.clamp(Value, 0, 100)
        end
    end)

    ActionButton("RESTAURAR VELOCIDAD", function()
        local Character = Player.Character
        local Humanoid = Character and
            Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.WalkSpeed = 16
            Speed.Text = "16"
        end
    end)
end

-- LISTA DE JUGADORES
local function ESP()
    Clear()

    Section("JUGADORES")
    Info("Lista de jugadores en la partida.")

    for _, p in ipairs(Players:GetPlayers()) do
        Info(p.DisplayName .. "  (@" .. p.Name .. ")")
    end
end

-- AJUSTES
local function Settings()
    Clear()

    Section("AJUSTES DEL HUB")
    Info("ANGXXL-HUB V4.0")
    Info("Diseño: Purple Dark")
    Info("Interfaz: Desktop / Mobile")
    Info("Animaciones: Activadas")
    Info("Ventana: Movible")
    Info("Creador: ANGXXL")
end

-- BOTONES DE NAVEGACIÓN
local function Tab(text, y, callback)
    local B = Instance.new("TextButton")
    B.Parent = Side
    B.Size = UDim2.new(1, -14, 0, 39)
    B.Position = UDim2.fromOffset(7, y)
    B.BackgroundColor3 = Panel
    B.Text = text
    B.TextColor3 = White
    B.Font = Enum.Font.GothamBold
    B.TextSize = 12
    Corner(B, 7)

    B.MouseButton1Click:Connect(function()
        for _, item in ipairs(Side:GetChildren()) do
            if item:IsA("TextButton") then
                item.BackgroundColor3 = Panel
            end
        end

        B.BackgroundColor3 = Purple
        callback()
    end)
end

Tab("⌂  INICIO", 15, Home)
Tab("⚡  MOVIMIENTO", 62, Movement)
Tab("👁  JUGADORES", 109, ESP)
Tab("⚙  AJUSTES", 156, Settings)

-- BOTÓN FLOTANTE
local Float = Instance.new("TextButton")
Float.Parent = Gui
Float.Size = UDim2.fromOffset(55, 55)
Float.Position = UDim2.new(0, 20, 0.5, -27)
Float.BackgroundColor3 = Purple
Float.Text = "AX"
Float.TextColor3 = White
Float.Font = Enum.Font.GothamBlack
Float.TextSize = 19
Float.BorderSizePixel = 0
Float.Visible = true
Corner(Float, 15)

-- ANIMACIÓN DE APERTURA
local function OpenMenu()
    Main.Visible = true
    Main.Size = UDim2.fromOffset(500, 310)
    Main.BackgroundTransparency = 1

    Tween(Main, {
        Size = UDim2.fromOffset(570, 360),
        BackgroundTransparency = 0
    }, 0.3)
end

-- ANIMACIÓN DE CIERRE
local function HideMenu()
    local animation = Tween(Main, {
        Size = UDim2.fromOffset(500, 310),
        BackgroundTransparency = 1
    }, 0.2)

    animation.Completed:Connect(function()
        Main.Visible = false
        Main.Size = UDim2.fromOffset(570, 360)
        Main.BackgroundTransparency = 0
    end)
end

Float.MouseButton1Click:Connect(function()
    if Main.Visible then
        HideMenu()
    else
        OpenMenu()
    end
end)

Close.MouseButton1Click:Connect(HideMenu)

-- ARRASTRAR VENTANA Y BOTÓN FLOTANTE
local function MakeDraggable(object, handle)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then

            local delta = input.Position - dragStart

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

MakeDraggable(Main, Header)
MakeDraggable(Float, Float)

-- INICIAR
Home()

print("ANGXXL-HUB V4.0 cargado correctamente")
