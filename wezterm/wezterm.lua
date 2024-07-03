local wezterm = require 'wezterm'
local config = {}

config.font = wezterm.font 'JetBrains Mono'
config.color_scheme = 'Whimsy'
config.use_fancy_tab_bar = false
config.enable_tab_bar = false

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

local dimmer = { brightness = 0.1 }
config.background = {
	{
		source = {
			File = "/home/heli/Pictures/Wallpapers/LimbusCompany/durante_blurred.png"
		},
		repeat_x = 'NoRepeat',
		hsb = dimmer
	}
}

return config
