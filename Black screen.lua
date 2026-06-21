local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- GUI chính
local gui = Instance.new("ScreenGui")
gui.Name = "BlackScreenToggle"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Màn hình đen
local blackScreen = Instance.new("Frame")
blackScreen.Size = UDim2.new(1,0,1,0)
blackScreen.BackgroundColor3 = Color3.fromRGB(0,0,0)
blackScreen.BorderSizePixel = 0
blackScreen.Visible = false
blackScreen.ZIndex = 1
blackScreen.Parent = gui

-- Khung nút
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,180,0,60)
frame.Position = UDim2.new(0.05,0,0.3,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,35)
frame.BorderSizePixel = 0
frame.Parent = gui
frame.ZIndex = 10

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = frame

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0.4,0)
title.BackgroundTransparency = 1
title.Text = "BLACK SCREEN"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

-- Nút bật tắt
local button = Instance.new("TextButton")
button.Size = UDim2.new(0.9,0,0.4,0)
button.Position = UDim2.new(0.05,0,0.5,0)
button.BackgroundColor3 = Color3.fromRGB(0,170,255)
button.TextColor3 = Color3.new(1,1,1)
button.Font = Enum.Font.GothamBold
button.TextScaled = true
button.Text = "OFF"
button.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0,10)
btnCorner.Parent = button

-- Bật tắt
local enabled = false

button.MouseButton1Click:Connect(function()
	enabled = not enabled

	if enabled then
		blackScreen.Visible = true
		button.Text = "ON"
		button.BackgroundColor3 = Color3.fromRGB(0,200,100)
	else
		blackScreen.Visible = false
		button.Text = "OFF"
		button.BackgroundColor3 = Color3.fromRGB(0,170,255)
	end
end)

-- Kéo GUI
local dragging = false
local dragStart
local startPos

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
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

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart

		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)
