---@diagnostic disable: undefined-global
-- Hyprland Lua configuration
-- Converted from the user's existing hyprland.conf for Hyprland 0.56+
-- Keep the old hyprland.conf as a backup until this has been tested.

-- ----------------
-- -- MONITORS
-- ----------------
-- hl.monitor({
-- 	output = "HDMI-A-1",
-- 	mode = "preferred",
-- 	position = "auto",
-- 	scale = 1,
-- })
--
-- hl.monitor({
-- 	output = "HDMI-A-2",
-- 	mode = "preferred",
-- 	position = "auto",
-- 	scale = 1,
-- })

----------------
-- MONITORS
----------------
-- Left monitor
hl.monitor({
    output = "desc:ViewSonic Corporation VX3268-2KPC W5K203600240",
    mode = "2560x1440@60",
    position = "0x0",
    scale = 1
})
-- Right Monitor
hl.monitor({
    output = "desc:ViewSonic Corporation VX3268-2KPC W5K204200091",
    mode = "2560x1440@60",
    position = "2560x0",
    scale = 1
})

-- Other monitors
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})


-------------------
-- MY PROGRAMS
-------------------
local terminal = "ghostty"
local fileManager = "dolphin"
local menu = "wofi --show drun"
local browser = "google-chrome-stable"

-----------------------------
-- ENVIRONMENT VARIABLES
-----------------------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Dolphin - Open with
hl.env("XDG_MENU_PREFIX", "arch-")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- Japanese IME - Mozc (Wayland method)
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("SDL_IM_MODULE", "fcitx")

---------------------
-- LOOK AND FEEL
---------------------
hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 10,
		border_size = 2,

		["col.active_border"] = {
			colors = {
				"rgba(33ccffee)",
				"rgba(00ff99ee)",
			},
			angle = 45,
		},

		["col.inactive_border"] = "rgba(595959aa)",

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},

	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "master",
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = false,
	},

	input = {
		kb_layout = "us",
		sensitivity = 0,
		follow_mouse = 0,
		mouse_refocus = false,
		repeat_delay = 250,
		repeat_rate = 35,

		scroll_factor = 0.25,

		touchpad = {
			natural_scroll = false,
		},
	},
})

---------------------
-- ANIMATIONS
---------------------
hl.curve("easeOutQuint", {
	type = "bezier",
	points = { { 0.23, 1 }, { 0.32, 1 } },
})

hl.curve("easeInOutCubic", {
	type = "bezier",
	points = { { 0.65, 0.05 }, { 0.36, 1 } },
})

hl.curve("linear", {
	type = "bezier",
	points = { { 0, 0 }, { 1, 1 } },
})

hl.curve("almostLinear", {
	type = "bezier",
	points = { { 0.5, 0.5 }, { 0.75, 1 } },
})

hl.curve("quick", {
	type = "bezier",
	points = { { 0.15, 0 }, { 0.1, 1 } },
})

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

---------------------
-- INPUT / DEVICES
---------------------
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

hl.device({
	name = "logitech-mx-anywhere-3s",
	scroll_factor = 0.33,
})

-------------------
-- KEYBINDINGS
-------------------
local mainMod = "SUPER"

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo({ action = "toggle" }))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("sh -c 'killall waybar; sleep 0.2; waybar &'"))

-- Preserve the old SUPER+SHIFT+M monitor sequence, but use Lua monitor APIs
-- rather than the deprecated "hyprctl keyword monitor ..." syntax.
-- Reset dual monitors (HDMI / DisplayPort)
hl.bind(
    mainMod .. " + SHIFT + M",
    hl.dsp.exec_cmd("hyprctl reload")
)

hl.bind("F4", hl.dsp.exec_cmd("ghostty"))

-- Japanese ON/OFF: trigger on key release, matching old bindr behavior
hl.bind("CTRL + SHIFT + SPACE", hl.dsp.exec_cmd("fcitx5-remote -o"), {
	release = true,
})
hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("fcitx5-remote -c"), {
	release = true,
})
-- Agar Mini: International 1 -> English / IME OFF
hl.bind("Muhenkan", hl.dsp.exec_cmd("fcitx5-remote -c"), {
	release = true,
})
-- Agar Mini: International 3 -> Japanese / IME ON
hl.bind("Henkan_Mode", hl.dsp.exec_cmd("fcitx5-remote -o"), {
	release = true,
})

-- Screenshot to clipboard
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]), { release = true })

-- Move focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))

-- Workspaces
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i, follow = true }))
end

hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10, follow = true }))

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = true }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {
	mouse = true,
})
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {
	mouse = true,
})

-- Audio / brightness: old bindel = repeating + locked
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ repeating = true, locked = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ repeating = true, locked = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })

-- Media: old bindl = locked
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

------------------------------
-- WINDOWS AND WORKSPACES
------------------------------
-- Ignore maximize requests from apps
hl.window_rule({
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix dragging issues with XWayland empty windows
hl.window_rule({
	match = {
		xwayland = true,
		class = "^$",
		title = "^$",
	},
	float = true,
	no_initial_focus = true,
})

-----------------
-- AUTOSTART
-----------------
hl.on("hyprland.start", function()
	hl.exec_cmd("fcitx5 -d")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("waybar")
	hl.exec_cmd("swaync")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("/home/hiroki/scripts/mount_znas.sh")
end)
