--##################
--## WINDOWRULE ###
--##################

local TOP_RIGHT = { 1650, 50 }
local BOTTOM_RIGHT = { 1460, 970 }
local SMALL = { 900, 600 }

local float_classes = {
    "blueman-manager",
    "blueman-services",
    "nwg-look",
    "rog-control-center",
    "kvantummanager",
    "xfce-polkit",
    "engrampa",
    "nm-connection-editor",
    "system-config-printer",
    "hyprland-share-picker",
    "org.bleachbit.BleachBit",
    "exo-desktop-item-edit",
    "xdg-desktop-portal-gtk",
    "org.gnome.eog",
    "org.gnome.seahorse.Application",
    "qt6ct",
}

local float_titles = {
    "Font Manager",
    "Volume Control",
    "Qalculate!",
    "Library",
    "Add bookmark",
}

local thunar = "^(thunar|Thunar)$"
hl.window_rule({
    name = "float-utility-class",
    match = {
        class = "^(" .. table.concat(float_classes, "|") .. ")$",
    },
    float = true,
    center = true,
    persistent_size = true,
})

hl.window_rule({
    name = "float-utility-title",
    match = {
        title = "^(" .. table.concat(float_titles, "|") .. ")$",
    },
    float = true,
    center = true,
    persistent_size = true,
})

hl.window_rule({
    name = "float-small",
    match = {
        class = "^(org\\.gnome\\.seahorse\\.Application|org\\.polymc\\.PolyMC|nwg-look)$",
    },
    float = true,
    size = SMALL,
    center = true,
})

-- Приложения
hl.window_rule({
    name = "telegram-media",
    match = {
        class = "^org\\.telegram\\.desktop$",
        title = "^Media viewer",
    },
    float = true,
    center = true,
})

hl.window_rule({
    name = "winetricks",
    match = {
        class = "^zenity$",
        title = "^(Winetricks - .*|winetricks)$",
    },
    float = true,
    center = true,
})

hl.window_rule({
    name = "flameshot",
    match = {
        class = "^flameshot$",
    },
    float = true,
    fullscreen = true,
})

hl.window_rule({
    name = "rog-control-center",
    match = {
        class = "^rog-control-center$",
    },
    float = true,
    size = { 1000, 500 },
    center = true,
})

hl.window_rule({
    name = "lutris-main",
    match = {
        class = "^net\\.lutris\\.Lutris$",
        title = "^Lutris$",
    },
    float = true,
    size = { 1340, 750 },
    center = true,
})
hl.window_rule({
    name = "kitty",
    match = {
        class = "^kitty$",
    },
    float = false,
    opacity = "0.9 0.8",
    border_size = 2,
})

hl.window_rule({
    name = "polkit-focus",
    match = {
        class = "^xfce-polkit$",
    },
    stay_focused = true,
})

hl.window_rule({
    name = "blueman-rename",
    match = {
        class = "^blueman-manager$",
        title = "^Rename device$",
    },
    float = true,
    stay_focused = true,
})

hl.window_rule({
    name = "ueberzugpp",
    match = {
        class = "^ueberzugpp",
    },
    float = true,
    no_initial_focus = true,
})

hl.window_rule({
    name = "dev-tools",
    match = {
        title = "^DevToolsApp$",
    },
    float = true,
    move = "50% 15%",
    size = SMALL,
})


hl.window_rule({
    name = "peaclock",
    match = {
        class = "^peaclock$",
    },
    float = true,
    pin = true,
    size = { 500, 260 },
    move = { 711, 60 },
    opacity = "0.9 0.8",
    border_size = 2,
})

hl.window_rule({
    name = "zen-pip",
    match = {
        class = "^zen",
        title = "^Picture-in-Picture$",
    },
    float = true,
    pin = true,
    size = { 250, 140 },
    move = TOP_RIGHT,
    no_initial_focus = true,
    border_size = 2,
    suppress_event = "activatefocus",
})

hl.window_rule({
    name = "steam-games",
    match = {
        class = "^steam_app_",
    },
    fullscreen = true,
})

-- Thunar
hl.window_rule({
    name = "thunar-dialogs",
    match = {
        class = thunar,
        title = '^(Rename ".*\\..*"|Confirm to replace files|Attention)$',
    },
    float = true,
    center = true,
    persistent_size = true,
})

hl.window_rule({
    name = "thunar-progress",
    match = {
        class = thunar,
        title = "^File Operation Progress$",
    },
    float = true,
    move = BOTTOM_RIGHT,
    suppress_event = "activatefocus",
})

hl.window_rule({
    name = "thunar-stayfocused",
    match = {
        class = thunar,
        title = '^(Attention|Rename ".*\\..*"|Create Document from .*|New .* \\.\\.\\.|Create New Folder)$',
    },
    stay_focused = true,
})

-- Tags
hl.window_rule({
    name = "tag-float",
    match = { tag = "float" },
    float = true,
})

hl.window_rule({
    name = "tag-opaque",
    match = { tag = "opaque" },
    opacity = "1.0 override",
})

hl.window_rule({
    name = "tag-bordered",
    match = { tag = "bordered" },
    border_size = 2,
})

-- Layers
hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    animation = "slide right",
})

hl.layer_rule({
    match = { namespace = "awww-daemon" },
    no_anim = true,
})

hl.layer_rule({
    match = { namespace = "selection" },
    no_anim = true,
})

-- Workspaces
hl.workspace_rule({
    workspace = "special:magic",
    layout = "dwindle",
})
