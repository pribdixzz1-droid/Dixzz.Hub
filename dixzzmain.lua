--[[
    Dixzz.Hub - Gojo Edition
    Roblox Studio LocalScript
    Safe UI starter for your own Roblox experience.
    Zone buttons and toggles are UI controls only; they do not automate
    or manipulate another game's mechanics.
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("DixzzHub")
if old then old:Destroy() end

local zones = {
    "Forest Zone", "Desert Zone", "Snowy Zone", "Candy Zone",
    "Swamp Zone", "Ocean Zone", "Volcano Zone", "Blossom Zone",
    "Galaxy Zone", "Planet X Zone", "Haunted Graveyard",
    "Fairy Castle", "Fantasy Expansion", "Mount Olympus", "Pirate Cove"
}

local purple = Color3.fromRGB(145, 75, 255)
local dark = Color3.fromRGB(13, 13, 19)
local panel = Color3.fromRGB(25, 22, 34)
local white = Color3.fromRGB(245, 242, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "DixzzHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(520, 390)
main.Position = UDim2.new(0.5, -260, 0.5, -195)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = purple
stroke.Thickness = 2
stroke.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundColor3 = Color3.fromRGB(35, 22, 52)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "Dixzz.Hub"
title.TextColor3 = white
title.Font = Enum.Font.GothamBold
title.TextSize = 25
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -32, 0, 22)
subtitle.Position = UDim2.fromOffset(16, 62)
subtitle.BackgroundTransparency = 1
subtitle.Text = "BREAK AND STEAL AN EGG  |  GOJO EDITION"
subtitle.TextColor3 = purple
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 11
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -43, 0, 13)
close.BackgroundColor3 = Color3.fromRGB(95, 38, 115)
close.Text = "×"
close.TextColor3 = white
close.Font = Enum.Font.GothamBold
close.TextSize = 22
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local zoneTitle = Instance.new("TextLabel")
zoneTitle.Size = UDim2.fromOffset(220, 25)
zoneTitle.Position = UDim2.fromOffset(16, 94)
zoneTitle.BackgroundTransparency = 1
zoneTitle.Text = "SELECT FARM ZONE"
zoneTitle.TextColor3 = white
zoneTitle.Font = Enum.Font.GothamBold
zoneTitle.TextSize = 14
zoneTitle.TextXAlignment = Enum.TextXAlignment.Left
zoneTitle.Parent = main

local zoneFrame = Instance.new("ScrollingFrame")
zoneFrame.Size = UDim2.fromOffset(290, 225)
zoneFrame.Position = UDim2.fromOffset(16, 124)
zoneFrame.BackgroundColor3 = panel
zoneFrame.BorderSizePixel = 0
zoneFrame.ScrollBarThickness = 5
zoneFrame.ScrollBarImageColor3 = purple
zoneFrame.CanvasSize = UDim2.fromOffset(0, #zones * 36)
zoneFrame.Parent = main
Instance.new("UICorner", zoneFrame).CornerRadius = UDim.new(0, 9)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = zoneFrame

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 7)
padding.PaddingLeft = UDim.new(0, 7)
padding.PaddingRight = UDim.new(0, 7)
padding.Parent = zoneFrame

local selectedZone = zones[1]
local zoneButtons = {}

local function refreshZones()
    for name, button in pairs(zoneButtons) do
        button.BackgroundColor3 = (name == selectedZone)
            and Color3.fromRGB(83, 43, 125) or Color3.fromRGB(39, 34, 49)
    end
end

for i, name in ipairs(zones) do
    local button = Instance.new("TextButton")
    button.Name = "Zone_" .. i
    button.Size = UDim2.new(1, -4, 0, 30)
    button.BackgroundColor3 = Color3.fromRGB(39, 34, 49)
    button.BorderSizePixel = 0
    button.Text = name
    button.TextColor3 = white
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.Parent = zoneFrame
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)
    zoneButtons[name] = button

    button.MouseButton1Click:Connect(function()
        selectedZone = name
        refreshZones()
        selectedLabel.Text = "Selected: " .. selectedZone
    end)
end
refreshZones()

local settings = Instance.new("Frame")
settings.Size = UDim2.fromOffset(190, 225)
settings.Position = UDim2.fromOffset(320, 124)
settings.BackgroundColor3 = panel
settings.BorderSizePixel = 0
settings.Parent = main
Instance.new("UICorner", settings).CornerRadius = UDim.new(0, 9)

local settingsTitle = Instance.new("TextLabel")
settingsTitle.Size = UDim2.new(1, -20, 0, 28)
settingsTitle.Position = UDim2.fromOffset(10, 8)
settingsTitle.BackgroundTransparency = 1
settingsTitle.Text = "FARM SETTINGS"
settingsTitle.TextColor3 = white
settingsTitle.Font = Enum.Font.GothamBold
settingsTitle.TextSize = 13
settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
settingsTitle.Parent = settings

local function makeToggle(text, y)
    local state = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 34)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(54, 45, 65)
    button.BorderSizePixel = 0
    button.TextColor3 = white
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 12
    button.Parent = settings
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    local function update()
        button.Text = text .. ": " .. (state and "ON" or "OFF")
        button.BackgroundColor3 = state and Color3.fromRGB(91, 48, 139)
            or Color3.fromRGB(54, 45, 65)
    end
    update()

    button.MouseButton1Click:Connect(function()
        state = not state
        update()
    end)
    return button
end

makeToggle("Auto Egg (UI)", 47)
makeToggle("Auto Diamond (UI)", 89)
makeToggle("Farm Both (UI)", 131)

local selectedLabel = Instance.new("TextLabel")
selectedLabel.Size = UDim2.new(1, -20, 0, 34)
selectedLabel.Position = UDim2.fromOffset(10, 176)
selectedLabel.BackgroundTransparency = 1
selectedLabel.Text = "Selected: " .. selectedZone
selectedLabel.TextColor3 = Color3.fromRGB(205, 185, 235)
selectedLabel.Font = Enum.Font.Gotham
selectedLabel.TextSize = 11
selectedLabel.TextWrapped = true
selectedLabel.Parent = settings

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -32, 0, 20)
footer.Position = UDim2.fromOffset(16, 359)
footer.BackgroundTransparency = 1
footer.Text = "UI DEMO • Toggles are visual only • For your own Roblox Studio game"
footer.TextColor3 = Color3.fromRGB(145, 133, 160)
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.Parent = main

-- Drag window using the header
local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
