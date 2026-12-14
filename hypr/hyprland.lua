-- Monitors
hl.monitor({ output = "DP-1", mode = "3440x1440@239.98", position = "0x0", scale = 1 })
hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "3440x0", scale = 1, transform = 3 })

-- Programs
local terminal = "kitty"
local fileManager = "dolphin"
local menu = "rofi -show drun"
local browser = "chromium"

-- Autostart
hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("sleep 1 && awww img /usr/share/backgrounds/forestlake.jpg")
	hl.exec_cmd(terminal, { workspace = "1" })
	hl.exec_cmd(browser, { workspace = "6 silent" })
	hl.exec_cmd("spotify")
end)

-- Environment Variables
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Look, Feel & Input
hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 1,
		col = {
			active_border = { colors = { "rgb(f2cdcd)", "rgb(f5c2e7)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},
	decoration = {
		rounding = 0,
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
			enabled = false,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
	animations = {
		enabled = false,
	},
	dwindle = {
		preserve_split = true,
	},
	master = {
		new_status = "master",
	},
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = false,
	},
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "ctrl:swapcaps",
		kb_rules = "",
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

-- Device config
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-- Keybindings
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("~/.local/bin/zen.sh"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
-- Refresh Waybar's caps lock indicator (non_consuming: Caps Lock still works normally)
-- release = true: caps lock turns OFF on key release, so refresh after the key comes up
hl.bind("Caps_Lock", hl.dsp.exec_cmd("sleep 0.05; pkill -RTMIN+8 waybar"), { non_consuming = true, ignore_mods = true, release = true })
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("~/.local/bin/keybinds.sh"))
hl.bind(mainMod .. " + Escape",hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))

-- Vim-style focus movement
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

-- Swap tiled windows (Super+Shift+hjkl) and resize (Super+Ctrl+hjkl)
for key, dir in pairs({ h = "left", l = "right", k = "up", j = "down" }) do
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
end
hl.bind(mainMod .. " + CTRL + h", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + l", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + k", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + j", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })

-- Workspaces 1-5 live on DP-1 (ultrawide), 6-10 on DP-2 (vertical)
for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "DP-1", default = (i == 1), persistent = true })
end
for i = 6, 10 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "DP-2", default = (i == 6), persistent = (i == 6) })
end

-- Workspaces 1-10
for i = 1, 10 do
	local key = tostring(i % 10)
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Send current workspace to the other monitor
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.workspace.move({ monitor = "+1" }))

-- Scratchpad
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

-- Scroll workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- 60% keyboard backtick & tilde
hl.bind("code:108", hl.dsp.exec_cmd("wtype '`'"))
hl.bind("SHIFT + code:108", hl.dsp.exec_cmd("wtype '~'"))

-- Discord global shortcuts (via xdg-desktop-portal-hyprland)
hl.bind("Delete", hl.dsp.global("discord:discord-toggle-mute"))
hl.bind("Home", hl.dsp.global("discord:discord-toggle-deafen"))

-- Mouse move & resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume & brightness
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

-- Media controls
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind(mainMod .. " + ALT + Right", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind(mainMod .. " + ALT + Left", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Window Rules
hl.window_rule({
	name = "audio-mixer",
	match = { class = "^(wiremix|.*pavucontrol.*)$" },
	float = true,
	size = "700 450",
	move = "monitor_w-720 60",
	suppress_event = "maximize fullscreen",
})

hl.window_rule({
	name = "dolphin-float",
	match = { class = "^org\\.kde\\.dolphin$" },
	float = true,
	size = "monitor_w*0.45 monitor_h*0.7",
	center = true,
})

hl.window_rule({
	name = "spotify-workspace",
	match = { class = "^[Ss]potify$" },
	workspace = "4",
})

hl.window_rule({
	name = "steam-games-fullscreen",
	match = { class = "^steam_app_.*", title = "^World of Warcraft$" },
	fullscreen = true,
})

hl.window_rule({
	name = "steam-workspace",
	match = { class = "^[Ss]team$" },
	monitor = "DP-1",
	workspace = "3",
})

hl.window_rule({
	name = "kitty-no-maximize",
	match = { class = "^(kitty|oc-local)$" },
	suppress_event = "maximize fullscreen",
})
