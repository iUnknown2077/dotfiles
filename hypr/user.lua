--- Autostart ---
hl.on("hyprland.start", function()
	hl.exec_cmd("protonvpn-app")
	hl.exec_cmd("pika-backup-monitor")
	hl.exec_cmd("sleep 3 && shelly-notifications")
end)

--- Keyboard & Input ---
hl.config({
	input = {
		kb_layout = "pl",
		kb_variant = "",
		kb_options = "",

		follow_mouse = 1,
		sensitivity = 0,
		accel_profile = "flat",

		touchpad = {
			natural_scroll = false,
		},
	},
})

--- Binds ---
hl.bind("SUPER + ALT + RETURN", hl.dsp.exec_cmd("kitty", { float = true, center = true, size = { 900, 600 } })) -- Branding (Floating Kitty)
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("kitty -1 fish -c yazi")) -- Yazi (File manager)
hl.unbind("SUPER + E")
hl.bind("SUPER + E", hl.dsp.exec_cmd("~/.config/quickshell/ii/scripts/filemanager/launch.sh")) -- ii (File manager)
hl.unbind("SUPER + W")
hl.bind("SUPER + W", hl.dsp.exec_cmd("firefox")) -- Firefox (Browser)
hl.unbind("SUPER + C")
hl.bind("SUPER + C", hl.dsp.exec_cmd("kitty -1 fish -c nvim")) -- NeoVim (Code editor)
hl.unbind("SUPER + X")
hl.bind("SUPER + X", hl.dsp.exec_cmd("obsidian")) -- Obsidian (Text editor)
hl.unbind("CTRL + SHIFT + ESCAPE")
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd("kitty -1 fish -c btop")) -- btop (Task manager)

--- Rules ---

-- Suppress maximize
hl.window_rule({
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix xwayland drags
hl.window_rule({
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Signal
hl.window_rule({
	match = { class = "^([Ss]ignal)$" },
	focus_on_activate = false,
	no_screen_share = true,
})

-- Game launchers
hl.window_rule({
	match = { class = "^([Ss]team|[Hh]eroic|net.lutris.Lutris|io.github.Faugus.faugus-launcher)$" },
	no_blur = true,
	no_shadow = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	immediate = true,
})

-- Games
hl.window_rule({
	match = { class = "^(gamescope)$" },
	no_blur = true,
	no_shadow = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	immediate = true,
})
hl.window_rule({
	match = {
		class = "^(steam_app.*)$",
		title = "^(.*[Ff]ortnite.*)$",
	},
	no_blur = true,
	no_shadow = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	immediate = true,
	float = true,
	center = true,
	size = { 1920, 1080 },
})

-- VMs
hl.window_rule({
	match = {
		class = "^(virt-manager)$",
		title = "^(.*QEMU/KVM.*)$",
	},
	float = true,
	center = true,
	size = { 1600, 900 },
})

-- File manager
hl.window_rule({
	match = { class = "^(org.kde.dolphin)$" },
	float = true,
	center = true,
	size = { 1500, 850 },
})

-- Volume mixer
hl.window_rule({
	match = { class = "^(pavucontrol-qt)$" },
	float = true,
	center = true,
	size = { 1280, 800 },
})

-- Viewers
hl.window_rule({
	match = { class = "^(imv|mpv|org.pwmt.zathura)$" },
	float = true,
	center = true,
	size = { 1100, 700 },
})

-- Disable automatic HDR
hl.config({
	render = {
		cm_auto_hdr = 0,
	},
})
