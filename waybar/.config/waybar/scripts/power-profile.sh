#!/usr/bin/env bash
# Switch between the balanced and performance power profiles.

if [[ $(powerprofilesctl get) == performance ]]; then
	next=balanced
else
	next=performance
fi

if powerprofilesctl set "$next"; then
	notify-send -a "Power profile" -h string:x-dunst-stack-tag:power-profile "${next^}"
else
	notify-send -a "Power profile" -u critical -t 6000 "Could not switch to $next"
fi
pkill -RTMIN+10 -x waybar # refresh the temperature module, which shows the profile
