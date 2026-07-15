-- Rayfield Gen2 example. Loads the self-hosted copy and builds a small menu.
-- Full docs: https://docs.sirius.menu/rayfield-gen2
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SyncOfficialSpec/Rayfield_Gen2_Copy/main/source.lua"))()

local Window = Rayfield:CreateWindow({
	name = "Gen2 Example",
	subtitle = "self-hosted copy",
})

-- Home tab
local Home = Window:CreateTab({ name = "Home" })

Home:CreateSection({ name = "Toggles" })

Home:CreateToggle({
	name = "Auto Sprint",
	currentValue = false,
	callback = function(value)
		print("Auto Sprint:", value)
	end,
})

Home:CreateToggle({
	name = "God Mode",
	currentValue = false,
	callback = function(value) end,
})

Home:CreateSection({ name = "Actions" })

Home:CreateButton({
	name = "Say hello",
	callback = function()
		print("hello from Rayfield Gen2")
	end,
})

-- Settings tab
local Settings = Window:CreateTab({ name = "Settings" })

Settings:CreateSlider({
	name = "Walk Speed",
	range = { 16, 200 },
	increment = 1,
	suffix = "spd",
	currentValue = 16,
	callback = function(value)
		local char = game.Players.LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum.WalkSpeed = value end
	end,
})

Settings:CreateDropdown({
	name = "Aim Part",
	options = { "Head", "Torso", "Arms", "Legs" },
	currentValue = "Head",
	callback = function(value)
		print("Aim Part:", value)
	end,
})

Settings:CreateInput({
	name = "Player name",
	callback = function(text)
		print("Input:", text)
	end,
})

Settings:CreateKeybind({
	name = "Toggle key",
	callback = function() end,
})
