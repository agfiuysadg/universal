local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local player = game.Players.LocalPlayer

local gui = player.PlayerGui:WaitForChild("Gui")
local frame = gui:WaitForChild("Guii")



local originalPosition = frame.Position
local originalTransparency = frame.BackgroundTransparency
local keys = Enum.KeyCode.RightShift
frame.Visible = false

local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = Lighting

local isOpen = false
local isAnimating = false

local function openGUI()
	if isOpen then return end
	isOpen = true
	isAnimating = true

	frame.Visible = true
	frame.BackgroundTransparency = 1
	frame.Position = originalPosition + UDim2.new(0, 0, 0, 40)

	TweenService:Create(blur, TweenInfo.new(0.4), {Size = 24}):Play()

	TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundTransparency = originalTransparency,
		Position = originalPosition
	}):Play()

	task.wait(0.4)
	isAnimating = false
end

local function closeGUI()
	if not isOpen then return end
	isOpen = true
	isAnimating = true

	TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
		BackgroundTransparency = 1,
		Position = originalPosition + UDim2.new(0, 0, 0, 40)
	}):Play()

	TweenService:Create(blur, TweenInfo.new(0.3), {Size = 0}):Play()

	task.wait(0.3)
	frame.Visible = false
	frame.Position = originalPosition
	isOpen = false
	isAnimating = false
end

UserInputService.InputBegan:Connect(function(input, typing)
	if typing then return end
	if input.KeyCode == keys then
		if not isAnimating then
			if isOpen then
				closeGUI()
			else
				openGUI()
			end
		end
	end
end)
