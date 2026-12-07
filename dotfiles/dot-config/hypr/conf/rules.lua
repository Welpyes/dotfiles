hl.window_rule({
  name = "launcher",
  match = { class = "^(launcher)$" },
  ["hyprbars:no_bar"] = true,
  float = true,
  size = { 300, 500 },
  center = true,
})

hl.window_rule({
  name = "sane-floating-size",
  match = { float = true },
  max_size = { "monitor_w * 0.7", "monitor_h * 0.7" },
})

-- hl.window_rule({
--   name = "no-hyprbars-adobe",
--   match = { title = "(?i).*(adobe|photoshop).*" },
--   ["hyprbars:no_bar"] = true,
-- })
hl.window_rule({
  name = "no-hyprbars-adobe",
  match = { initial_title = "(?i).*(adobe|photoshop).*" },
  ["hyprbars:no_bar"] = true,
})
 
hl.layer_rule({
  match = { namespace = "^launcher$" },
  blur = true,
  ignore_alpha = 0.5,
})
