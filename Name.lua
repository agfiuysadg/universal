local player = game.Players.LocalPlayer
local gui = player.PlayerGui:WaitForChild("Gui")
local Name = "universal script"

local Frame = gui:WaitForChild("Guii")
local NameFrame = Frame:WaitForChild("Name")
local NameText = NameFrame:WaitForChild("Name")


local function updateName()
	NameText.Text = Name
end

while true do
	updateName()
	wait(1)
end
