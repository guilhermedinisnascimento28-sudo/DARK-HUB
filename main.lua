



local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DARK_HUB_V2"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 390)
frame.Position = UDim2.new(0.5, -160, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "DARK HUB V2"
title.TextColor3 = Color3.fromRGB(175, 90, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.Parent = frame

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.86, 0, 0, 38)
    button.Position = UDim2.new(0.07, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(38, 35, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = name .. " : OFF"
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and " : ON" or " : OFF")
        callback(active)
    end)
end

local function getEnemies()
    local folder = workspace:FindFirstChild("Enemies")
    if not folder then return {} end

    local found = {}

    for _, npc in ipairs(folder:GetChildren()) do
        local humanoid = npc:FindFirstChildOfClass("Humanoid")
        local root = npc:FindFirstChild("HumanoidRootPart")

        if humanoid and humanoid.Health > 0 and root then
            table.insert(found, npc)
        end
    end

    return found
end

local function equipBow()
    local character = player.Character
    local backpack = player:FindFirstChild("Backpack")

    if not character or not backpack then return end

    local bow = character:FindFirstChild("Bow")
        or backpack:FindFirstChild("Bow")

    if bow then
        character:FindFirstChildOfClass("Humanoid"):EquipTool(bow)
    end
end

local farmEnabled = false
local questEnabled = false

createButton("AUTO FARM", 70, function(on)
    farmEnabled = on

    if on then
        task.spawn(function()
            while farmEnabled do
                equipBow()

                local enemies = getEnemies()
                if enemies[1] then
                    print("Alvo encontrado:", enemies[1].Name)
                end

                task.wait(1)
            end
        end)
    end
end)

createButton("AUTO QUEST", 120, function(on)
    questEnabled = on

    if on then
        task.spawn(function()
            while questEnabled do
                local questGiver = workspace:FindFirstChild("QuestGiver")

                if questGiver then
                    print("QuestGiver encontrado!")
                end

                task.wait(1)
            end
        end)
    end
end)

createButton("AUTO COLLECT", 170, function(on)
    print("Auto Collect:", on)
end)

createButton("AUTO BOSS", 220, function(on)
    print("Auto Boss:", on)
end)

createButton("SPEED", 270, function(on)
    local humanoid = player.Character
        and player.Character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = on and 24 or 16
    end
end)

createButton("JUMP POWER", 320, function(on)
    local humanoid = player.Character
        and player.Character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = on and 75 or 50
    end
end)

print("DARK HUB V2 LOADED!")
