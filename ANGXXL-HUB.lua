
--========================================
--          ANGXXL-HUB V5.1
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIGURACION
local Settings = {
    ESPPlayers = false,
    ESPMonsters = false,
    ESPObjects = false,
    Aimbot = false,
    ShowNames = true,
    ShowDistance = true,
    FullBright = false,
    AntiLag = false,
    FPS = true,
    Speed = 16
}

-- COLORES
local Purple = Color3.fromRGB(145,65,210)
local Dark = Color3.fromRGB(17,17,24)
local Panel = Color3.fromRGB(27,27,38)
local White = Color3.fromRGB(245,245,250)

-- ELIMINAR GUI ANTERIOR
local old = PlayerGui:FindFirstChild("ANGXXL-HUB")
if old then old:Destroy() end

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ANGXXL-HUB"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- BOTON FLOTANTE
local Float = Instance.new("TextButton")
Float.Size = UDim2.fromOffset(55,55)
Float.Position = UDim2.new(0,15,0.5,0)
Float.BackgroundColor3 = Purple
Float.Text = "A"
Float.TextColor3 = White
Float.TextSize = 25
Float.Font = Enum.Font.GothamBold
Float.Parent = Gui

Instance.new("UICorner",Float).CornerRadius = UDim.new(1,0)

-- VENTANA
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310,350)
Main.Position = UDim2.new(0.5,-155,0.5,-175)
Main.BackgroundColor3 = Dark
Main.Visible = false
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Border = Instance.new("UIStroke")
Border.Color = Purple
Border.Thickness = 2
Border.Parent = Main

-- TITULO
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-45,0,45)
Title.BackgroundTransparency = 1
Title.Text = "ANGXXL-HUB V5.1"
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
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(10,55)
Content.Size = UDim2.new(1,-20,1,-65)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.CanvasSize = UDim2.new(0,0,0,500)
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,7)
Layout.Parent = Content

-- FUNCION BOTONES
local function AddButton(name,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-5,0,36)
    b.BackgroundColor3 = Panel
    b.TextColor3 = White
    b.TextSize = 13
    b.Font = Enum.Font.Gotham
    b.Text = name
    b.Parent = Content

    Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- INTERRUPTORES
local function AddToggle(name,key,callback)
    local b

    local function Update()
        b.Text = name .. ": " ..
            (Settings[key] and "ACTIVADO" or "DESACTIVADO")
        b.BackgroundColor3 = Settings[key] and
            Color3.fromRGB(65,35,95) or Panel
    end

    b = AddButton("",function()
        Settings[key] = not Settings[key]
        if callback then callback() end
        Update()
    end)

    Update()
    return b
end

-- VELOCIDAD
local SpeedButton

local function ApplySpeed()
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = Settings.Speed
    end
end

SpeedButton = AddButton("VELOCIDAD: 16",function()
    Settings.Speed = Settings.Speed + 1
    if Settings.Speed > 100 then
        Settings.Speed = 1
    end

    SpeedButton.Text = "VELOCIDAD: " .. Settings.Speed
    ApplySpeed()
end)

-- OPCIONES V5.0
AddToggle("ESP Personas","ESPPlayers")
AddToggle("ESP Monstruos","ESPMonsters")
AddToggle("ESP Objetos","ESPObjects")
AddToggle("Aimbot","Aimbot")
AddToggle("Mostrar nombres","ShowNames")
AddToggle("Mostrar distancia","ShowDistance")

-- FULLBRIGHT
local function UpdateLighting()
    if Settings.FullBright then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.new(1,1,1)
        Lighting.OutdoorAmbient = Color3.new(1,1,1)
    else
        Lighting.GlobalShadows = true
    end
end

AddToggle("FullBright","FullBright",UpdateLighting)

-- ANTILAG LOCAL
local function UpdateAntiLag()
    if Settings.AntiLag then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
    end
end

AddToggle("AntiLag","AntiLag",UpdateAntiLag)

-- FPS
local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.fromOffset(110,25)
FPSLabel.Position = UDim2.new(1,-120,0,10)
FPSLabel.BackgroundTransparency = 1
FPSLabel.TextColor3 = White
FPSLabel.Font = Enum.Font.GothamBold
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

AddToggle("Contador FPS","FPS")

-- GUARDAR / CARGAR EN MEMORIA
local SavedSettings

AddButton("GUARDAR CONFIGURACION",function()
    SavedSettings = table.clone(Settings)
    print("Configuracion guardada en memoria")
end)

AddButton("CARGAR CONFIGURACION",function()
    if SavedSettings then
        for key,value in pairs(SavedSettings) do
            Settings[key] = value
        end
        ApplySpeed()
        UpdateLighting()
        UpdateAntiLag()
        print("Configuracion cargada")
    end
end)

-- ANIMACION
local function Open()
    Main.Visible = true
    Main.Size = UDim2.fromOffset(250,290)

    TweenService:Create(
        Main,
        TweenInfo.new(0.25,Enum.EasingStyle.Back),
        {Size=UDim2.fromOffset(310,350)}
    ):Play()
end

Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
    if Main.Visible then Open() end
end)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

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

-- VELOCIDAD AL REAPARECER
Player.CharacterAdded:Connect(function()
    task.wait(1)
    ApplySpeed()
end)

print("ANGXXL-HUB V5.1 cargado")
