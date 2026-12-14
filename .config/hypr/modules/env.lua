--############################
--## ENVIRONMENT VARIABLES ###
--############################


hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
hl.env("SCRIPTS", "$HOME/.local/bin")
