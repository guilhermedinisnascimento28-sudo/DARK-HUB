


repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DARK_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 300)
frame.Position = UDim2.new(0.5, -150, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "DARK HUB V1"
title.TextColor3 = Color3.fromRGB(180, 90, 255)
title.TextSize = 25
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function makeButton(name, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.85, 0, 0, 38)
    button.Position = UDim2.new(0.075, 0, 0, position)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name .. " : OFF"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and " : ON" or " : OFF")
    end)
end

makeButton("AUTO FARM", 65)
makeButton("AUTO COLLECT", 110)
makeButton("AUTO QUEST", 155)
makeButton("AUTO BOSS", 200)

print("DARK HUB LOADED!")
