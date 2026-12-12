-- Crimson Nocturne palette based on the user's gothic wallpaper.
hl.config({
    general = {
        col = {
            active_border = {
                colors = { "rgba(ff344fee)", "rgba(ffbc61ee)" },
                angle = 45,
            },
            inactive_border = "rgba(5a263399)",
        },
    },
    misc = {
        background_color = "rgba(10080cff)",
    },
})

hl.window_rule({
    match = { pin = 1 },
    border_color = "rgba(ff344fee) rgba(ffbc61cc)",
})
