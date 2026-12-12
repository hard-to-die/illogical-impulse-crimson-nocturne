hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )

-- Keep Super-tap as the Illogical Impulse application search. Remove the
-- overlapping modifier-only workspace-number overlay so one tap has one action.
hl.unbind("SUPER_L")
hl.unbind("SUPER_R")
