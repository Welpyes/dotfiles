local vars = require("conf/vars")
local term = vars.term

-- Applications
hl.bind("ALT + Return",         hl.dsp.exec_cmd(term))
hl.bind("ALT + Shift + Return", hl.dsp.exec_cmd(term))

-- hl.bind("ALT + space", hl.dsp.exec_cmd(
--   "footclient --app-id=launcher luajit " .. os.getenv("HOME") .. "/.config/hypr/fl.lua"
-- ))

hl.bind("ALT + space",   hl.dsp.exec_cmd(vars.menu))
-- hl.bind("ALT + r",     hl.dsp.exec_cmd(vars.menuRun))

hl.bind("ALT + e", hl.dsp.exec_cmd(vars.fileManager))

-- Window management
hl.bind("ALT + q",         hl.dsp.window.close())
hl.bind("ALT + Shift + r", hl.dsp.reload_config())
hl.bind("ALT + Shift + q", hl.dsp.exit())

hl.bind("ALT + f",         hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind("ALT + s", function()
    local window = hl.get_active_window()
    local monitor = hl.get_active_monitor()
    if window == nil or monitor == nil then return end

    if window.floating then
        hl.dispatch(hl.dsp.window.float({ action = "disable" }))
    else
        local w = math.floor(monitor.width / monitor.scale * 0.7)
        local h = math.floor(monitor.height / monitor.scale * 0.7)
        hl.dispatch(hl.dsp.window.float({ action = "enable" }))
        hl.dispatch(hl.dsp.window.resize({ x = w, y = h, relative = false }))
        hl.dispatch(hl.dsp.window.center())
    end
end)
hl.bind("ALT + Shift + m", hl.dsp.layout("togglesplit"))

-- Hold ALT and drag: LMB moves active window, RMB resizes it.
hl.bind("ALT + mouse:272", hl.dsp.window.drag(),    { mouse = true })
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- sway: bindsym Print exec grim ~/Pictures/Screenshots/<date>.png
hl.bind("Print", hl.dsp.exec_cmd("grim ~/Pictures/Screenshots/$(date '+%d%m%y-%H%M%s').png"))

-- Focus
hl.bind("ALT + h", hl.dsp.focus({ direction = "left" }))
hl.bind("ALT + j", hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + k", hl.dsp.focus({ direction = "up" }))
hl.bind("ALT + l", hl.dsp.focus({ direction = "right" }))

-- Move windows
hl.bind("ALT + Shift + h", hl.dsp.window.move({ direction = "left" }))
hl.bind("ALT + Shift + j", hl.dsp.window.move({ direction = "down" }))
hl.bind("ALT + Shift + k", hl.dsp.window.move({ direction = "up" }))
hl.bind("ALT + Shift + l", hl.dsp.window.move({ direction = "right" }))

hl.bind("ALT + c",         hl.dsp.window.cycle_next())
hl.bind("ALT + Shift + c", hl.dsp.window.cycle_next({ next = false }))

hl.bind("ALT + bracketleft",  hl.dsp.focus({ workspace = "prev" }))
hl.bind("ALT + bracketright", hl.dsp.focus({ workspace = "next" }))

-- Workspaces 1-10: sway used $mod+<n> and $mod+Shift+<n>
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key "0"
    hl.bind("ALT + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind("ALT + Shift + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})

hl.gesture({
  fingers = 3,
  direction = "down",
  action = "close"
})

-- Resize (sway: resize grow/shrink <axis> 20px).
-- Hyprland 0.57.2: dsp.window.resize takes a table { x, y, relative?, window? }.
hl.bind("CTRL + ALT + h", hl.dsp.window.resize({ x = 20,  y = 0, relative = true }))
hl.bind("CTRL + ALT + j", hl.dsp.window.resize({ x = 0,  y = -20, relative = true }))
hl.bind("CTRL + ALT + k", hl.dsp.window.resize({ x = 0,  y = 20,  relative = true }))
hl.bind("CTRL + ALT + l", hl.dsp.window.resize({ x = -20, y = 0, relative = true }))

-- sway: move left/right/up/down 20px. Hyprland direction-move shifts by
-- window size; for pixel moves use window.move({ x = -20, relative = true }).
hl.bind("ALT + Left",  hl.dsp.window.move({ direction = "left" }))
hl.bind("ALT + Down",  hl.dsp.window.move({ direction = "down" }))
hl.bind("ALT + Up",    hl.dsp.window.move({ direction = "up" }))
hl.bind("ALT + Right", hl.dsp.window.move({ direction = "right" }))

-- Multimedia keys (pactl understands @DEFAULT_SINK@ / @DEFAULT_SOURCE@)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("pactl set-sink-mute   @DEFAULT_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"),      { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"),      { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true })
