-- AIMLAB | UI DEMO
-- Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AimLabDemo"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Main window
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 210)
frame.Position = UDim2.new(0.5, -130, 0.5, -105)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 29)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(65, 65, 85)
stroke.Thickness = 1
stroke.Parent = frame

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 42)
header.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
header.Text = "  AIMLAB  |  MENU"
header.TextColor3 = Color3.fromRGB(255, 255, 255)
header.TextXAlignment = Enum.TextXAlignment.Left
header.Font = Enum.Font.GothamBold
header.TextSize = 15
header.Parent = frame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 10)
headerCorner.Parent = header

-- Drag functionality
local dragging = false
local dragInput
local dragStart
local startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Button creator
local function createButton(text, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.new(0, 10, 0, position)
    button.BackgroundColor3 = Color3.fromRGB(42, 42, 55)
    button.TextColor3 = Color3.fromRGB(235, 235, 235)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.Text = text
    button.BorderSizePixel = 0
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = button

    return button
end

-- Buttons
local testButton = createButton("Test Button: OFF", 55)
local closeButton = createButton("Close Menu", 105)

-- Test toggle
local enabled = false

testButton.MouseButton1Click:Connect(function()
    enabled = not enabled

    testButton.Text = enabled
        and "Test Button: ON"
        or "Test Button: OFF"

    testButton.BackgroundColor3 = enabled
        and Color3.fromRGB(35, 100, 70)
        or Color3.fromRGB(42, 42, 55)
end)

-- Close
closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("AimLab demo loaded successfully")
