#!/usr/bin/env bash
# Notification bell for waybar, uses dunst's own history.
# Usage: notifications.sh status|toggle|read|dnd

case $1 in
toggle)
	# Close what is on screen, or bring back the most recent ones
	if [[ $(dunstctl count displayed) -gt 0 ]]; then
		dunstctl close-all
	else
		for _ in 1 2 3 4 5; do dunstctl history-pop; done
	fi
	;;
read)
	# Mark everything as read, so nothing comes back
	dunstctl close-all
	dunstctl history-clear
	;;
dnd)
	dunstctl set-paused toggle
	pkill -RTMIN+9 -x waybar
	;;
status)
	if [[ $(dunstctl is-paused) == true ]]; then
		waiting=$(dunstctl count waiting)
		text="<span color='#7C9EAD'> 󰂛 </span> "
		[[ $waiting -gt 0 ]] && text+="$waiting "
		echo "$text"
	else
		echo "<span color='#FFD740'> 󰂚 </span> "
	fi
	;;
*)
	echo "Usage: ${0##*/} status|toggle|read|dnd" >&2
	exit 1
	;;
esac
