--- Autostart ---
hl.on("hyprland.start", function()
	-- VPN client, starts minimized in the background
	hl.exec_cmd("protonvpn-app")

	-- Pika Backup, monitor daemon
	hl.exec_cmd("pika-backup-monitor")

	-- Shelly notifications, waits 3s so the sessions bus is ready
	hl.exec_cmd("sleep 3 && shelly-notifications")
end)
