hl.config({
    general = { layout = "dwindle" },
    dwindle = { force_split = 2 },
})

for i = 1, 5 do
  hl.workspace_rule({
    workspace = tostring(i),
    persistent = true,
  })
end
