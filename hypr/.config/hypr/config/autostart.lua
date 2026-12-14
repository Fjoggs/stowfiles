-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- Apps started with systemd:
-- hyprpolkitagent, hypridle, hyprpaper, hyprsunset, waybar
--
hl.on("hyprland.start", function()
	hl.exec_cmd("uwsm app -- nm-applet")
	hl.exec_cmd("uwsm app -- firefox", { workspace = "2 silent" })
	hl.exec_cmd("uwsm app -- steam", { workspace = "5 silent" })
	hl.exec_cmd("uwsm app -- discord", { workspace = "6 silent" })
	hl.exec_cmd("uwsm app -- keepassxc", { workspace = "9 silent" })
	hl.exec_cmd("wl-paste --type text --watch cliphist store ")
	hl.exec_cmd("wl-paste --type image --watch cliphist store ")
end)
