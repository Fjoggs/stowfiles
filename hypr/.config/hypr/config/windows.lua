--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
	name = "float-galculator",
	match = {
		class = "galculator",
		title = "galculator",
	},
	float = true,
})

hl.window_rule({
	name = "float-pavucontrol",
	match = {
		class = "org.pulseaudio.pavucontrol",
		title = "Volume Control",
	},
	float = true,
})

hl.window_rule({
	name = "float-blueman-manager",
	match = {
		class = "blueman-manager",
		title = "Bluetooth Devices",
	},
	float = true,
})

-- Opened from the network module in waybar
hl.window_rule({
	name = "float-network-settings",
	match = { class = "^nm-connection-editor$" },
	float = true,
	center = true,
})

-- Opened from the temperature module in waybar
hl.window_rule({
	name = "float-btop",
	match = { class = "^btop$" },
	float = true,
	size = "1600 900",
	center = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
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

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(false)

-- The workspace rules in autostart.lua only catch the loader/updater windows of
-- these apps, so the main windows are matched by class instead.
hl.window_rule({
	name = "steam-workspace",
	match = {
		class = "^steam$",
		title = "^Steam$", -- main window only, not menus/dialogs
	},
	workspace = "5 silent",
})

hl.window_rule({
	name = "discord-workspace",
	match = { class = "^discord$" },
	workspace = "6 silent",
})

-- Notifications (dunst) slide in from the screen edge
hl.layer_rule({
	name = "notifications-slide",
	match = { namespace = "^notifications$" },
	animation = "slide right",
})
