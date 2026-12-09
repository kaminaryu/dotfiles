-- Hyprland configuration (Lua format)
-- Converted from hyprland.conf for Hyprland 0.57+.

------------------
---- MONITORS ----
------------------

-- Fallback for any monitor not explicitly configured
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "wofi --show drun"
local noteEditor  = "obsidian"
local bluetooth   = "blueman-manager"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("copyq")
    hl.exec_cmd("vicinae server")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 25,
        border_size = 2,

        col = {
            active_border   = { colors = { "rgba(550055ff)", "rgba(d500ffff)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },
})

hl.config({
    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.67,

        shadow = {
            enabled        = false,
            range          = 60,
            render_power   = 2,
            color          = "rgba(1a001aee)",
            color_inactive = "rgba(00000000)",
        },

        blur = {
            enabled        = true,
            size           = 6,
            passes         = 2,
            noise          = 0.1,
            contrast       = 1,
            vibrancy       = 0.1696,
            ignore_opacity = true,
        },
    },
})

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 2.5,  bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.5,  bezier = "almostLinear", style = "slide" })

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    misc = {
        force_default_wallpaper   = -1,
        disable_hyprland_logo     = false,
        disable_splash_rendering  = true,
        middle_click_paste        = false,
    },
})


---------------------------
---- WINDOW/LAYER RULES ----
---------------------------

hl.window_rule({
    name  = "godot-opacity",
    match = { class = "^(Godot)$" },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    name  = "timer-opacity",
    match = { class = "^(org.gnome.clocks)$" },
    float   = true,
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    name  = "ibazaar-opacity",
    match = { class = "^(com.example.i_bazaar)$" },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    name  = "krita-opacity",
    match = { class = "^(krita)$" },
    opacity = "1.0 override 1.0 override",
})

hl.window_rule({
    name  = "godot-game-float",
    match = { initial_title = "^Godot$", class = "negative:^Godot$" },
    float = true,
})

-- Ignore maximize requests from apps.
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland.
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_initial_focus = true,
})

-- Vicinae layer rules
hl.layer_rule({
    name  = "vicinae-blur",
    match = { namespace = "vicinae" },
    blur         = true,
    ignore_alpha = 0,
})

hl.layer_rule({
    name  = "vicinae-no-animation",
    match = { namespace = "vicinae" },
    no_anim = true,
})


-------------
---- INPUT ----
-------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity  = 0.69,
        accel_profile = "flat",

        touchpad = {
            natural_scroll = true,
            scroll_factor  = 0.3,
        },
    },
})


-------------------
---- KEYBINDINGS ----
-------------------

hl.config({
    binds = {
        scroll_event_delay = 0,
    },
})

local mainMod    = "SUPER"
local resizeScale = 50

-- Custom keybinds
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))
hl.bind("Print",                   hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(mainMod .. " + F",         hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + W",         hl.dsp.exec_cmd("killall waybar; waybar"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())

-- Cycle active windows
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

hl.bind("ALT + SHIFT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next({ next = false }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- Resize with mainMod + hjkl (hold to keep resizing)
hl.bind(mainMod .. " + l", hl.dsp.window.resize({ x =  resizeScale, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + h", hl.dsp.window.resize({ x = -resizeScale, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + k", hl.dsp.window.resize({ x = 0, y =  resizeScale, relative = true }), { repeating = true })
hl.bind(mainMod .. " + j", hl.dsp.window.resize({ x = 0, y = -resizeScale, relative = true }), { repeating = true })

hl.bind(mainMod .. " + Q",     hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C",     hl.dsp.window.close())
hl.bind(mainMod .. " + M",     hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + E",     hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V",     hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R",     hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B",     hl.dsp.exec_cmd(bluetooth))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("vicinae toggle"))

-- Move focus to the next monitor
hl.bind(mainMod .. " + Tab",       hl.dsp.focus({ monitor = "+1" }))
-- Move current workspace to the next monitor
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.workspace.move({ monitor = "+1" }))
-- Move workspace to specific monitor
hl.bind(mainMod .. " + ALT + 1",   hl.dsp.workspace.move({ monitor = "0" }))
hl.bind(mainMod .. " + ALT + 2",   hl.dsp.workspace.move({ monitor = "1" }))

-- Move active workspace
hl.bind(mainMod .. " + left",  hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ workspace = "r+1" }))

-- Move active window to prev/next workspace
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ workspace = "r-1" }))

-- Switch workspaces / move window to workspace with mainMod + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + grave",         hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + grave", hl.dsp.window.move({ workspace = 10 }))

-- Scroll to control volume
hl.bind(mainMod .. " + mouse_down", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"))

-- Middle mouse button to play/pause
hl.bind(mainMod .. " + mouse:274", hl.dsp.exec_cmd("playerctl play-pause"))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- 4-finger horizontal swipe switches workspaces
hl.gesture({
    fingers   = 4,
    direction = "left",
    action    = function()
        hl.dispatch(hl.dsp.focus({ workspace = "r+1" }))
    end,
})
hl.gesture({
    fingers   = 4,
    direction = "right",
    action    = function()
        hl.dispatch(hl.dsp.focus({ workspace = "r-1" }))
    end,
})

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do local path = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr/hyprmoncfg-monitors.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end
