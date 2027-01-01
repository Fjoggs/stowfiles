---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
-- Programs used in the binds below
local terminal = "wezterm"
local fileManager = "thunar"
local menu = "hyprlauncher"

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + q", hl.dsp.window.close())

-- Lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))

-- Clipboard history (does nothing if the picker is cancelled)
hl.bind(
  mainMod .. " + V",
  hl.dsp.exec_cmd(
    [[sel=$(cliphist list | hyprlauncher --quiet --dmenu); [ -n "$sel" ] && printf '%s\n' "$sel" | cliphist decode | wl-copy]]
  )
)

-- Screenshots
hl.bind("ALT + Next", hl.dsp.exec_cmd("hyprshot -m window --clipboard-only"))    -- dwindle only
hl.bind("SHIFT + Next", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))  -- dwindle only
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only")) -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9] (without following it)
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Custom workspaces
hl.bind(mainMod .. " + Next", hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + Prior", hl.dsp.focus({ workspace = 12 }))
hl.bind(mainMod .. " + End", hl.dsp.focus({ workspace = 13 }))
hl.bind(mainMod .. " + Home", hl.dsp.focus({ workspace = 14 }))
hl.bind(mainMod .. " + Delete", hl.dsp.focus({ workspace = 15 }))

hl.bind(mainMod .. "+ SHIFT + Next", hl.dsp.window.move({ workspace = 11, follow = false }))
hl.bind(mainMod .. "+ SHIFT + Prior", hl.dsp.window.move({ workspace = 12, follow = false }))
hl.bind(mainMod .. "+ SHIFT + End", hl.dsp.window.move({ workspace = 13, follow = false }))
hl.bind(mainMod .. "+ SHIFT + Home", hl.dsp.window.move({ workspace = 14, follow = false }))
hl.bind(mainMod .. "+ SHIFT + Delete", hl.dsp.window.move({ workspace = 15, follow = false }))

-- Move windows in stack/workspace
hl.bind(mainMod .. "+ SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. "+ SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. "+ SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. "+ SHIFT + down", hl.dsp.window.move({ direction = "d" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
local volume = "~/.config/hypr/scripts/volume.sh " -- changes the volume and shows a notification
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd(volume .. "up"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd(volume .. "down"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioMute",
  hl.dsp.exec_cmd(volume .. "mute"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioMicMute",
  hl.dsp.exec_cmd(volume .. "mic-mute"),
  { locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
