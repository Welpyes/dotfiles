-- Ported from ~/Projects/sway/config.
-- Hyprland 0.55+ Lua config. `require` paths resolve relative to this file's
-- directory (~/.config/hypr by default).

require("conf/vars")
require("conf/monitors")
require("conf/env")
require("conf/decor")
require("conf/autostart")
require("conf/binds")
require("conf/input")
require("conf/layouts")
require("conf/rules")
require("conf/plugins")

-- >>> MacShell (added by install.sh) >>>
-- Load the generated MacShell autostart and keybind module.
require("macshell")
-- Liquid Glass: blur behind the shell surfaces
hl.layer_rule({ name = "macdock",  match = { namespace = "macdock"  }, blur = true, ignore_alpha = 0.2,  no_anim = true })
hl.layer_rule({ name = "macspot",  match = { namespace = "macspot"  }, blur = true, ignore_alpha = 0.05, no_anim = true })
hl.layer_rule({ name = "macbarbg", match = { namespace = "macbarbg" }, blur = true, ignore_alpha = 0.05, no_anim = true })
hl.layer_rule({ name = "macshot",  match = { namespace = "macshot"  }, no_anim = true })
-- <<< MacShell <<<
