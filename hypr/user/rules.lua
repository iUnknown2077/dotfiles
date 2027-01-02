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

-- Disable automatic HDR
hl.config({
	render = {
		cm_auto_hdr = 0,
	},
})

-- Signal
hl.window_rule({
	match = { class = "^(signal)$" },
	focus_on_activate = false,
	no_screen_share = true,
})

-- Game launchers
hl.window_rule({
	match = {
		class = "^([Ss]team|[Hh]eroic|net\\.lutris\\.Lutris|io\\.github\\.Faugus\\.faugus-launcher|org\\.prismlauncher\\.PrismLauncher)$",
	},
	no_blur = true,
	no_shadow = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	immediate = true,
})

-- Games
hl.window_rule({
	match = { class = "^(steam_app.*|gamescope|com\\.mojang\\.minecraft)$" },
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
	size = { "monitor_h*0.8*16/9", "monitor_h*0.8" },
})

-- ii Apps fallback
hl.window_rule({ -- PDF (9:16)
	match = { class = "^(org\\.pwmt\\.zathura)$" },
	float = true,
	center = true,
	size = { "monitor_h*0.75*9/16", "monitor_h*0.75" },
})
hl.window_rule({ -- Gallery, Video and File Manager (16:9)
	match = { class = "^(imv|mpv|org\\.kde\\.dolphin)$" },
	float = true,
	center = true,
	size = { "monitor_h*0.75*16/9", "monitor_h*0.75" },
})
