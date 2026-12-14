package.path = os.getenv("HOME") .. "/.config/hypr/?.lua;" .. package.path

require("modules.monitors")
require("modules.exec-once")
require("modules.deco")
require("modules.windowrule")
require("modules.input")
require("modules.env")
require("modules.binds")
os.execute("hyprctl keyword render:cm_auto_hdr 0")
os.execute("hyprctl keyword render:direct_scanout 0")
