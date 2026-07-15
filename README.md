# Rayfield Gen2 (self-hosted copy)

A self-hosted mirror of the **Rayfield Gen2** UI library so you can load it
straight from this repo, the same easy way you'd load Gen1. Gen2 is a ground-up
rebuild by Sirius that builds its whole interface in code (no model to load).

Original library and docs by Sirius: <https://docs.sirius.menu/rayfield-gen2>

## Load it

```lua
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SyncOfficialSpec/Rayfield_Gen2_Copy/main/source.lua"))()
```

## Quick start

```lua
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SyncOfficialSpec/Rayfield_Gen2_Copy/main/source.lua"))()

local Window = Rayfield:CreateWindow({
	name = "My Menu",
	subtitle = "Rayfield Gen2",
})

local Home = Window:CreateTab({ name = "Home" })

Home:CreateSection({ name = "Combat" })

Home:CreateToggle({
	name = "Auto Sprint",
	currentValue = false,
	callback = function(value)
		print("toggled:", value)
	end,
})

Home:CreateButton({
	name = "Notify me",
	callback = function()
		print("clicked")
	end,
})

Home:CreateSlider({
	name = "Walk Speed",
	range = { 16, 200 },
	increment = 1,
	suffix = "spd",
	currentValue = 16,
	callback = function(value) end,
})

Home:CreateDropdown({
	name = "Weapon",
	options = { "Sword", "Bow", "Rifle" },
	currentValue = "Sword",
	callback = function(value) end,
})

Home:CreateInput({
	name = "Name",
	callback = function(text) end,
})
```

See [`example.lua`](example.lua) for a fuller demo.

## The API in one line

`Rayfield:CreateWindow{...}` → `Window:CreateTab{...}` → `Tab:CreateToggle{...}` /
`CreateButton` / `CreateSlider` / `CreateDropdown` / `CreateInput` / `CreateKeybind` /
`CreateColorPicker` / `CreateSection` / `CreateStat` / `CreateTag` / `CreateGroup`.

Every element takes a single table. Property names work in either case
(`name` or `Name`, `callback` or `Callback`, `currentValue` or `CurrentValue`,
`range`, `increment`, `suffix`, `options`, `icon`, `flag`, ...). Full reference:
<https://docs.sirius.menu/rayfield-gen2>.

## Credit

Rayfield and Rayfield Gen2 are made by **Sirius** (<https://sirius.menu>). This
repo only re-hosts the library file so it can be loaded from here; all credit for
the library goes to Sirius. Licensed under MIT — see [`LICENSE`](LICENSE).
