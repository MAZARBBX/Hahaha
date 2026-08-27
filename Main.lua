local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local infiniteJump = false
local holdToJump = false
local holdingSpace = false

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "YaisHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 180)
frame.Position = UDim2.new(0.5, -125, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

--// Titel
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "Yais Hub"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.Parent = frame

--// Infinite Jump knop
local infiniteButton = Instance.new("TextButton")
infiniteButton.Size = UDim2.new(0, 210, 0, 45)
infiniteButton.Position = UDim2.new(0, 20, 0, 55)
infiniteButton.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
infiniteButton.Text = "Infinite Jump: OFF"
infiniteButton.TextColor3 = Color3.fromRGB(255, 255, 255)
infiniteButton.TextSize = 16
infiniteButton.Font = Enum.Font.GothamBold
infiniteButton.Parent = frame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = infiniteButton

--// Hold to Jump knop
local holdButton = Instance.new("TextButton")
holdButton.Size = UDim2.new(0, 210, 0, 45)
holdButton.Position = UDim2.new(0, 20, 0, 110)
holdButton.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
holdButton.Text = "Hold to Jump: OFF"
holdButton.TextColor3 = Color3.fromRGB(255, 255, 255)
holdButton.TextSize = 16
holdButton.Font = Enum.Font.GothamBold
holdButton.Parent = frame

local holdCorner = Instance.new("UICorner")
holdCorner.CornerRadius = UDim.new(0, 8)
holdCorner.Parent = holdButton

--// Infinite Jump
infiniteButton.MouseButton1Click:Connect(function()
	infiniteJump = not infiniteJump

	if infiniteJump then
		infiniteButton.Text = "Infinite Jump: ON"
		infiniteButton.BackgroundColor3 = Color3.fromRGB(50, 170, 80)
	else
		infiniteButton.Text = "Infinite Jump: OFF"
		infiniteButton.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
	end
end)

--// Hold to Jump
holdButton.MouseButton1Click:Connect(function()
	holdToJump = not holdToJump

	if holdToJump then
		holdButton.Text = "Hold to Jump: ON"
		holdButton.BackgroundColor3 = Color3.fromRGB(50, 170, 80)
	else
		holdButton.Text = "Hold to Jump: OFF"
		holdButton.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
	end
end)

--// Space indrukken
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.Space then
		holdingSpace = true
	end
end)

--// Space loslaten
UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.Space then
		holdingSpace = false
	end
end)

--// Infinite jump
UserInputService.JumpRequest:Connect(function()
	if infiniteJump then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

--// Hold to Jump
task.spawn(function()
	while true do
		task.wait(0.08)

		if holdToJump and infiniteJump and holdingSpace then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end
end)
