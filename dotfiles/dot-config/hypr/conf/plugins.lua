hl.config({
    plugin = {
        hyprbars = {
            bar_color = "rgb(2b2b2b)",
            bar_height = 24,
            bar_padding = 10,
            on_double_click = "hyprctl dispatch fullscreen 1",
            bar_part_of_window = true,
            bar_precedence_over_border = true,
            bar_buttons_alignment = "left",
            icon_on_hover = true,
            bar_text_font = "Ioskeley Mono Nerd Font"
        },
    },
})

hl.plugin.hyprbars.add_button({
    bg_color = "rgb(fc391f)",
    fg_color = "rgb(fbfbfb)",
    size = 10,
    icon = " ",
    action = "hyprctl dispatch 'hl.dsp.window.close()'",
})

hl.plugin.hyprbars.add_button({
    bg_color = "rgb(31e722)",
    fg_color = "rgb(000000)",
    size = 10,
    icon = " ",
    action = [[hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
})

hl.plugin.hyprbars.add_button({
    bg_color = "rgb(eaec23)",
    fg_color = "rgb(000000)",
    size = 10,
    icon = " ",
    action = [[hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })']],
})
