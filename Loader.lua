-- EVADE ULTIMATE HUB
-- UI Script

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "EvadeUltimateHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 270, 0, 350)
frame.Position = UDim2.new(0.5, -135, 0.5, -175)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "EVADE ULTIMATE HUB"
title.TextColor3 = Color3.fromRGB(0, 255, 170)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local y = 55
local states = {}

local function addToggle(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 35)
    button.Position = UDim2.new(0, 10, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.Text = name .. ": OFF"
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    states[name] = false

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        button.Text = name .. (states[name] and ": ON" or ": OFF")
        button.BackgroundColor3 = states[name]
            and Color3.fromRGB(0, 130, 90)
            or Color3.fromRGB(40, 40, 50)
    end)

    y = y + 42
end

addToggle("AutoFarm")
addToggle("AutoFarmEvent")
addToggle("AutoCollect")
addToggle("AutoRevive")
addToggle("ESP")
addToggle("Speed")
addToggle("AntiAFK")

print("Evade Ultimate Hub loaded!")
