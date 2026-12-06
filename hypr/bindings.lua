-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

local keyboard = require("default.hypr.keyboard")
local paths = require("default.hypr.paths")

hl.unbind("SUPER + SHIFT + C")
o.bind("SUPER + SHIFT + C", "Calendar", { webapp = "https://calendar.google.com" })
o.bind("SUPER + SHIFT + ALT + C", "Calendar Work", "omarchy-launch-webapp 'https://outlook.office.com/calendar' --user-data-dir='" .. paths.home .. "/.config/chromium-profile/garmin'")
hl.unbind("SUPER + SHIFT + E")
o.bind("SUPER + SHIFT + E", "Email", { webapp = "https://gmail.com" })
hl.unbind("SUPER + SHIFT + ALT + E")
o.bind("SUPER + SHIFT + ALT + E", "Email Work", "omarchy-launch-webapp 'https://outlook.office.com/mail' --user-data-dir='" .. paths.home .. "/.config/chromium-profile/garmin'")
o.bind("SUPER + SHIFT + ALT + T", "Teams Work", "omarchy-launch-webapp 'https://teams.cloud.microsoft/' --user-data-dir='" .. paths.home .. "/.config/chromium-profile/garmin'")

o.bind("SUPER + CTRL + M", "Sonos", "omarchy-launch-tui sinuous")
hl.unbind("SUPER + CTRL + P") -- unbind Power
o.bind("SUPER + CTRL + P", "Color picker", "pkill hyprpicker || hyprpicker -a")

-- omawarden
hl.unbind("SUPER + SHIFT + " .. keyboard.key("SLASH")) -- unbind 1Password
o.bind("SUPER + SHIFT + " .. keyboard.key("SLASH"), "Omarchy Bitwarden", "omarchy-shell shell toggle icyleaf.bitwarden")

o.window({ class = "org.quickshell", title = "(Bitwarden)" }, {
  float = true,
  center = true,
  size = { 1152, 768 }
})

-- Logitech MX Mechanical Mini:
-- we're using OpenLogi now
--o.bind("SUPER + H", nil, "omarchy dictation toggle")
--o.bind("SUPER + SHIFT + CTRL + SPACE", nil, "omarchy menu emoji")
--hl.unbind("SUPER + SHIFT + S") -- unbind Google Maps
--o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
o.bind("XF86Search", "Find command", "omarchy-shell shell toggle sgruendel.fzf")

-- Logitech MX Keys:
--o.bind("SUPER + A", nil, "omarchy dictation toggle")
--o.bind("SUPER + D", nil, "omarchy-shell shell toggle sgruendel.fzf")
