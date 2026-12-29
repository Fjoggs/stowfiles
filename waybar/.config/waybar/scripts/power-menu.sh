#!/usr/bin/env bash
# Power menu in hyprlauncher. Does nothing if it is cancelled.

choice=$(printf '%s\n' "󰌾  Lock" "󰍃  Log out" "󰜉  Restart" "󰐥  Shut down" |
	hyprlauncher --quiet --dmenu)

case $choice in
*Lock) loginctl lock-session ;;
*"Log out") uwsm stop ;;
*Restart) systemctl reboot ;;
*"Shut down") systemctl poweroff ;;
esac
