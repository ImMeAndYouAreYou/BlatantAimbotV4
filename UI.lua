-- UI Panel for ExunysDeveloperAimbot
local Env = getgenv().ExunysDeveloperAimbot
assert(Env and library, "Aimbot Environment or UI library missing")

local function setFOVCircleVisibility()
	local show = Env.FOVSettings.Enabled and Env.FOVSettings.Visible and Env.Settings.Enabled
	Env.FOVCircle.Visible = show
	Env.FOVCircleOutline.Visible = show
end

local ui = library:Load({
	sizex = 520,
	sizey = 480,
	theme = "AirHub",
	folder = "AirHub V2",
	extension = "cfg"
})

local tabAimbot = ui:Tab("Aimbot")
local tabFOV    = ui:Tab("FOV")
local tabKeys   = ui:Tab("Keys")
local tabDev    = ui:Tab("Developer")

-- Aimbot/Main
do
	local mainL = tabAimbot:Section({ name = "Main", side = "left" })
	local mainR = tabAimbot:Section({ name = "Tuning", side = "right" })

	mainL:Toggle({
		name = "Enabled",
		default = Env.Settings.Enabled,
		callback = function(v)
			Env.Settings.Enabled = v
			setFOVCircleVisibility()
		end
	})

	mainL:Toggle({
		name = "Team Check",
		default = Env.Settings.TeamCheck,
		callback = function(v) Env.Settings.TeamCheck = v end
	})

	mainL:Toggle({
		name = "Alive Check",
		default = Env.Settings.AliveCheck,
		callback = function(v) Env.Settings.AliveCheck = v end
	})

	mainL:Toggle({
		name = "Wall Check",
		default = Env.Settings.WallCheck,
		callback = function(v) Env.Settings.WallCheck = v end
	})

	mainL:Toggle({
		name = "Toggle Mode",
		default = Env.Settings.Toggle,
		callback = function(v) Env.Settings.Toggle = v end
	})

	mainL:Dropdown({
		name = "Lock Mode",
		content = { "CFrame", "mousemoverel" },
		default = (Env.Settings.LockMode == 2 and "mousemoverel") or "CFrame",
		callback = function(opt) Env.Settings.LockMode = (opt == "mousemoverel") and 2 or 1 end
	})

	mainL:Dropdown({
		name = "Lock Part",
		content = { "Head", "UpperTorso", "HumanoidRootPart", "LowerTorso" },
		default = Env.Settings.LockPart,
		callback = function(opt) Env.Settings.LockPart = opt end
	})

	mainR:Slider({
		name = "Sensitivity (s) [CFrame]",
		min = 0, max = 2, float = 0.05, default = Env.Settings.Sensitivity,
		text = "[value]s",
		callback = function(v) Env.Settings.Sensitivity = v end
	})

	mainR:Slider({
		name = "Sensitivity2 [MMR]",
		min = 0.5, max = 6, float = 0.1, default = Env.Settings.Sensitivity2,
		text = "[value]x",
		callback = function(v) Env.Settings.Sensitivity2 = v end
	})

	mainR:Toggle({
		name = "Offset To Move Direction",
		default = Env.Settings.OffsetToMoveDirection,
		callback = function(v) Env.Settings.OffsetToMoveDirection = v end
	})
	:Slider({
		min = 1, max = 30, float = 1, default = Env.Settings.OffsetIncrement,
		text = "Offset +[value]",
		flag = "OffsetInc",
		callback = function(v) Env.Settings.OffsetIncrement = v end
	})
end

-- FOV settings
do
	local fovL = tabFOV:Section({ name = "Circle", side = "left" })
	local fovR = tabFOV:Section({ name = "Style",  side = "right" })

	fovL:Toggle({
		name = "FOV Enabled",
		default = Env.FOVSettings.Enabled,
		callback = function(v)
			Env.FOVSettings.Enabled = v
			setFOVCircleVisibility()
		end
	})

	fovL:Toggle({
		name = "FOV Visible",
		default = Env.FOVSettings.Visible,
		callback = function(v)
			Env.FOVSettings.Visible = v
			setFOVCircleVisibility()
		end
	})

	fovL:Slider({
		name = "Radius",
		min = 10, max = 500, float = 1, default = Env.FOVSettings.Radius,
		text = "[value]",
		callback = function(v) Env.FOVSettings.Radius = v end
	})

	fovL:Slider({
		name = "Sides",
		min = 3, max = 128, float = 1, default = Env.FOVSettings.NumSides,
		text = "[value]",
		callback = function(v) Env.FOVSettings.NumSides = v end
	})

	fovR:Slider({
		name = "Thickness",
		min = 1, max = 5, float = 1, default = Env.FOVSettings.Thickness,
		text = "[value]",
		callback = function(v) Env.FOVSettings.Thickness = v end
	})

	fovR:Slider({
		name = "Transparency",
		min = 0, max = 1, float = 0.05, default = Env.FOVSettings.Transparency,
		text = "[value]",
		callback = function(v) Env.FOVSettings.Transparency = v end
	})

	fovR:Toggle({
		name = "Filled",
		default = Env.FOVSettings.Filled,
		callback = function(v) Env.FOVSettings.Filled = v end
	})

	fovR:Toggle({
		name = "Rainbow Color",
		default = Env.FOVSettings.RainbowColor,
		callback = function(v) Env.FOVSettings.RainbowColor = v end
	})

	fovR:Toggle({
		name = "Rainbow Outline",
		default = Env.FOVSettings.RainbowOutlineColor,
		callback = function(v) Env.FOVSettings.RainbowOutlineColor = v end
	})

	local colorSec = tabFOV:Section({ name = "Colors", side = "left" })

	colorSec:ColorPicker({
		name = "FOV Color",
		default = Env.FOVSettings.Color,
		defaultalpha = Env.FOVSettings.Transparency,
		callback = function(c)
			Env.FOVSettings.Color = c
			Env.FOVSettings.Transparency = c.A or Env.FOVSettings.Transparency
		end
	})
	:ColorPicker({
		name = "Outline Color",
		default = Env.FOVSettings.OutlineColor,
		defaultalpha = Env.FOVSettings.Transparency,
		callback = function(c)
			Env.FOVSettings.OutlineColor = c
		end
	})
	:ColorPicker({
		name = "Locked Color",
		default = Env.FOVSettings.LockedColor,
		defaultalpha = Env.FOVSettings.Transparency,
		callback = function(c)
			Env.FOVSettings.LockedColor = c
		end
	})
end

-- Keys
do
	local keys = tabKeys:Section({ name = "Bindings", side = "left" })
	keys:Keybind({
		name = "Trigger",
		default = Env.Settings.TriggerKey,
		blacklist = {},
		callback = function(key, fromsetting)
			-- fromsetting == true when user set a new key
			if fromsetting then
				Env.Settings.TriggerKey = key
			end
		end
	})
end

-- Developer / Advanced
do
	local devL = tabDev:Section({ name = "Update", side = "left" })
	local devR = tabDev:Section({ name = "Actions", side = "right" })

	devL:Dropdown({
		name = "Update Mode",
		content = { "RenderStepped", "Heartbeat", "Stepped" },
		default = Env.DeveloperSettings.UpdateMode,
		callback = function(opt) Env.DeveloperSettings.UpdateMode = opt end
	})

	devL:Dropdown({
		name = "Team Check Option",
		content = { "TeamColor", "Team" },
		default = Env.DeveloperSettings.TeamCheckOption or "TeamColor",
		callback = function(opt) Env.DeveloperSettings.TeamCheckOption = opt end
	})

	devL:Slider({
		name = "Rainbow Speed",
		min = 0.25, max = 5, float = 0.05, default = Env.DeveloperSettings.RainbowSpeed or 1,
		text = "[value]x",
		callback = function(v) Env.DeveloperSettings.RainbowSpeed = v end
	})

	devR:Button({
		name = "Restart Aimbot",
		callback = function()
			if Env.Restart then Env.Restart() end
		end
	})

	devR:Button({
		name = "Exit Aimbot",
		callback = function()
			if Env.Exit then Env:Exit() end
		end
	})
end

-- ensure FOV circle visibility reflects current toggles
setFOVCircleVisibility()

-- open the UI now
if not library.open then library:Close() end

-- start aimbot loop if not started
if Env.Load then Env:Load() end
