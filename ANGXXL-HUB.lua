
--========================================
--          ANGXXL-HUB V5.0
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURACIÓN
local Settings = {
    ESPPlayers = false,
    ESPMonsters = false,
    ESPObjects = false,
    Aimbot = false,
    ShowNames = true,
    ShowDistance = true,
    FullBright = false,
    AntiLag = false,
    FPS = true
}

-- ELIMINAR GUI ANTERIOR
local old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if old then old:Destroy() end

-- COLORES
local Purple = Color3.fromRGB(145,65,210)
local Dark = Color3.fromRGB(17,17,24)
local Panel = Color3.fromRGB(27,27,38)
local White = Color3.fromRGB(245,245,250)

-- SCREEN GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ANGXXL-HUB"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- BOTÓN FLOTANTE
local Float = Instance.new("TextButton")
Float.Size = UDim2.fromOffset(55,55)
Float.Position = UDim2.new(0,15,0.5,0)
Float.BackgroundColor3 = Purple
Float.Text = "A"
Float.TextColor3 = White
Float.TextSize = 25
Float.Font = Enum.Font.GothamBold
Float.Parent = Gui

Instance.new("UICorner",Float).CornerRadius =
    UDim.new(1,0)

-- VENTANA
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310,350)
Main.Position = UDim2.new(0.5,-155,0.5,-175)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius =
    UDim.new(0,12)

local Border = Instance.new("UIStroke")
Border.Color = Purple
Border.Thickness = 2
Border.Parent = Main

-- TÍTULO
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-45,0,45)
Title.BackgroundTransparency = 1
Title.Text = "ANGXXL-HUB V5.0"
Title.TextColor3 = Purple
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- CERRAR
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35,35)
Close.Position = UDim2.new(1,-40,0,5)
Close.BackgroundColor3 = Color3.fromRGB(170,45,65)
Close.Text = "X"
Close.TextColor3 = White
Close.Font = Enum.Font.GothamBold
Close.Parent = Main

Instance.new("UICorner",Close)

-- CONTENEDOR
local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(10,55)
Content.Size = UDim2.new(1,-20,1,-65)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,7)
Layout.Parent = Content

-- BOTONES DE OPCIONES
local function AddToggle(name,key)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,0,0,36)
    Button.BackgroundColor3 = Panel
    Button.TextColor3 = White
    Button.TextSize = 13
    Button.Font = Enum.Font.Gotham
    Button.Parent = Content

    Instance.new("UICorner",Button)

    local function Update()
        Button.Text = name .. ": " ..
            (Settings[key] and "ACTIVADO" or "DESACTIVADO")
    end

    Update()

    Button.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        Update()
    end)

    return Button
end

-- SECCIONES
AddToggle("ESP Personas","ESPPlayers")
AddToggle("ESP Monstruos","ESPMonsters")
AddToggle("ESP Objetos","ESPObjects")
AddToggle("Aimbot autorizado","Aimbot")
AddToggle("Mostrar nombres","ShowNames")
AddToggle("Mostrar distancia","ShowDistance")
AddToggle("FullBright","FullBright")
AddToggle("AntiLag","AntiLag")
AddToggle("Contador FPS","FPS")

-- ANIMACIÓN
local function Open()
    Main.Visible = true
    Main.Size = UDim2.fromOffset(250,290)

    TweenService:Create(
        Main,
        TweenInfo.new(0.25,Enum.EasingStyle.Back),
        {Size=UDim2.fromOffset(310,350)}
    ):Play()
end

local function CloseWindow()
    Main.Visible = false
end

Float.MouseButton1Click:Connect(function()
    if Main.Visible then
        CloseWindow()
    else
        Open()
    end
end)

Close.MouseButton1Click:Connect(CloseWindow)

-- ARRASTRAR VENTANA
local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position-dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- FPS
local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.fromOffset(110,25)
FPSLabel.Position = UDim2.new(1,-120,0,10)
FPSLabel.BackgroundTransparency = 1
FPSLabel.TextColor3 = White
FPSLabel.Parent = Gui

local frames = 0
local last = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1

    if os.clock()-last >= 1 then
        FPSLabel.Text = Settings.FPS and
            ("FPS: "..frames) or ""
        frames = 0
        last = os.clock()
    end
end)

-- FULLBRIGHT
local function UpdateLighting()
    if Settings.FullBright then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
    else
        Lighting.GlobalShadows = true
    end
end

-- AVISO DE FUNCIONES
-- ESP y AIMBOT requieren integración específica
-- con experiencias propias o autorizadas.
-- Los botones son controles de configuración,
-- no implementan todavía esas funciones.
-- Guardado persistente requiere almacenamiento autorizado.

print("ANGXXL-HUB V5.0 cargado")
