hl.config({
  general = { layout = "dwindle" },
  dwindle = { force_split = 2 },
})

for i = 1, 5 do
  hl.workspace_rule({
    workspace = tostring(i),
    persistent = true,
    monitor = "eDP-1",
  })
  hl.bind("ALT + " .. i, hl.dsp.focus({ workspace = i}))
  hl.bind("ALT + SHIFT + " .. i, hl.dsp.window.move({ workspace = i}))
end
