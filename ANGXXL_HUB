local script = [[
-- Goof Horror Chapter 2 Hack Script
-- Creador: [TU NOMBRE]

local Goofy = game.Players.LocalPlayer.Character.HumanoidRootPart
local ScreenGui = Instance.new("ScreenGui")
local TextLabel = Instance.new("TextLabel")

-- Configuración
local Speed = 80
local FriendColor = Color3.new(0, 1, 0) -- Verde
local GoofyColor = Color3.new(1, 0, 0) -- Rojo
local ShowInventory = true
local ShowDistance = true
local WallHack = true

-- Funciones
local function GetFriends()
    local friends = {}
    for _, player in ipairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer then
            table.insert(friends, player)
        end
    end
    return friends
end

local function GetGoofyPosition()
    local goofy = workspace:FindFirstChild("Goofy")
    if goofy then
        return goofy:FindFirstChild("HumanoidRootPart").Position
    else
        return nil
    end
end

-- GUI
ScreenGui.Parent = game.CoreGui
TextLabel.Parent = ScreenGui
TextLabel.Size = UDim2.new(0, 200, 0, 100)
TextLabel.TextSize = 14
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "Goof Horror Chapter 2 Hack"
TextLabel.TextStrokeTransparency = 0

-- Personalización de la GUI
local function UpdateGui()
    TextLabel.Text = "Goof Horror Chapter 2 Hack\nSpeed: " .. Speed .. "\nFriends: " .. #GetFriends() .. "\nGoofy: " .. (GetGoofyPosition() and "Visible" or "Not Visible")
end
UpdateGui()

-- Keybinds
local function OnKeyPressed(key)
    if key == "x" then
        Speed = Speed + 1
        UpdateGui()
    elseif key == "z" then
        Speed = math.max(0, Speed - 1)
        UpdateGui()
    end
end
game.Players.LocalPlayer.PlayerGui.Input inaccurate player.
