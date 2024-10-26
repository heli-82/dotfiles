local wezterm = require 'wezterm'
local config = {}

config.disable_default_key_bindings = true
config.font = wezterm.font 'JetBrains Mono'
config.color_scheme = 'Whimsy'
config.use_fancy_tab_bar = false
config.enable_tab_bar = false
config.enable_wayland = true
config.max_fps = 60

config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

config.colors = {
	foreground = "#C5C8C6",
	background = "#000000",
	-- cursor_bg = "#C5C8C6",
	-- cursor_fg = "#000000",
	ansi = {
		"#282A2E",
		"#A54242",
		"#8C9440",
		"#DE935F",
		"#5F819D",
		"#85678F",
		"#5E8D87",
		"#707880",
	},
	brights = {
		"#373B41",
		"#FF5555",
		"#B5BD68",
		"#F0C674",
		"#81A2BE",
		"#B294BB",
		"#8ABEB7",
		"#C5C8C6",
	},
}

local dimmerer = { brightness = 0.1 }
local dimmer = { brightness = 0.7 }
config.background = {
	--[[{
		source = {
			File = "/home/heli/Pictures/Wallpapers/LimbusCompany/durante_blurred.png"
		},
		repeat_x = 'NoRepeat',
		hsb = dimmerer
	},]]
	{
		source = {
			Gradient = {
				orientation = { Linear = { angle = -30.0 } },
				colors = {
					-- Base colors:
					-- #1D1E27, #15151C
					"#1C1D27",
					"#1C1D27", --"#442B37", -- replaces #1C1D27
					"#1C1D27",
					"#1C1D27",
					"#1A1A23",
					"#1A1A23",
					"#1A1A23",
					"#1A1A23",
					"#171820",
					"#171820",
					"#171820",
					"#171820",
					"#15151C",
					"#15151C",
					"#15151C", --"#44312A", -- replaces #15151C
					"#15151C",
				},
				interpolation = "Linear",
				noise = 0,
				segment_size = 16,
				segment_smoothness = 0.025,
			},
		},
		width = "110%",
		height = "110%",
		vertical_align = "Middle",
		horizontal_align = "Center",
	},
	{
		source = {
			File = wezterm.config_dir .. "/niko.png"
		},
		width = "254px",
		height = "178px",
		repeat_x = "NoRepeat",
		repeat_y = "NoRepeat",
		vertical_align = "Bottom",
		horizontal_align = "Right",
		vertical_offset = "-1.0cell",
		horizontal_offset = "0.0cell",
		hsb = dimmer
	}
}

return config
