--- Workspaces ---

--- Personal, very opinionated window rules ---
-- Tailored to my exact setup: workspace layout, installed apps, and habits.
-- These are NOT defaults or recommendations — if you're copying this config,
-- expect to rewrite most of it. :)

-- Proton VPN -> scratchpad, open silently
hl.window_rule({
	match = { class = "^(proton\\.vpn\\.app\\.gtk)$" },
	workspace = "special silent",
})

-- VMs -> workspace 4
hl.window_rule({
	match = { class = "^(virt-manager)$" },
	workspace = "4",
})

-- Game store & libraries -> workspace 6
hl.window_rule({
	match = {
		class = "^([Ss]team|[Hh]eroic|net\\.lutris\\.Lutris|io\\.github\\.Faugus\\.faugus-launcher|org\\.prismlauncher\\.PrismLauncher)$",
	},
	workspace = "6",
})

-- Games -> workspace 7
hl.window_rule({
	match = { class = "^(steam_app.*|gamescope|com\\.mojang\\.minecraft)$" },
	workspace = "7",
})

-- Roblox -> workspace 9, open silently
hl.window_rule({
	match = { class = "^(org\\.vinegarhq\\.Sober)$" },
	workspace = "9 silent",
})

-- Signal & Discord -> workspace 11, open silently
hl.window_rule({
	match = { class = "^(signal|vesktop)$" },
	workspace = "11 silent",
})
