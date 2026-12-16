local wezterm = require 'wezterm'
local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

-------------
-- Appearance
-------------

config.color_scheme = 'catppuccin-mocha'
config.window_background_opacity = 0.95

-- Change saturation and lightness of inactive panes
config.inactive_pane_hsb = {
  saturation = 0.9,
  brightness = 0.5,
}

-------
-- Font
-------

config.use_ime = true
config.font_size = 22

-- Specify fonts with priority
config.font = wezterm.font_with_fallback({
  { family = "Hack Nerd Font" },
  { family = "0xProto" },
  { family = "M+1Code Nerd Font" },
  { family = "Hiragino Sans" },
  { family = "Apple Color Emoji" },
})

config.hide_tab_bar_if_only_one_tab = true
config.audible_bell = 'SystemBeep'

local act = wezterm.action
-- Send F12 so Ctrl+B remains available to applications in Herdr panes.
local herdr_prefix = '\x1b[24~'
config.keys = {
  { key = '|', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'v') },
  { key = '_', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. '-') },
  { key = '_', mods = 'CMD', action = act.SendString(herdr_prefix .. '-') },
  -- The native zoom shortcut also catches Cmd+Shift+_. Handle Cmd+- as a raw key instead.
  { key = '-', mods = 'CMD', action = act.DisableDefaultAssignment },
  { key = 'raw:27', mods = 'CMD', action = act.DecreaseFontSize },
  { key = 'h', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'h') },
  { key = 'j', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'j') },
  { key = 'k', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'k') },
  { key = 'l', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'l') },
  { key = 'z', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'z') },
  { key = 'r', mods = 'SHIFT|CMD', action = act.SendString(herdr_prefix .. 'r') },
  { key = 'Enter', mods = 'SHIFT', action = act.SendString('\n') },
}

return config
