#!/usr/bin/env bash
# Change the volume and show it as a notification that updates in place.
# Looks are set by the [volume] rule in dunstrc.
# Usage: volume.sh up|down|mute|mic-mute

target=@DEFAULT_AUDIO_SINK@
case $1 in
up) wpctl set-volume -l 1 "$target" 5%+ ;;
down) wpctl set-volume "$target" 5%- ;;
mute) wpctl set-mute "$target" toggle ;;
mic-mute)
	target=@DEFAULT_AUDIO_SOURCE@
	wpctl set-mute "$target" toggle
	;;
*)
	echo "Usage: ${0##*/} up|down|mute|mic-mute" >&2
	exit 1
	;;
esac

state=$(wpctl get-volume "$target") || exit 1 # "Volume: 0.34" or "Volume: 0.34 [MUTED]"
percent=$(awk '{printf "%.0f", $2 * 100}' <<<"$state")

if [[ $1 == mic-mute ]]; then
	icon=󰍬 text="Microphone on"
	[[ $state == *MUTED* ]] && icon=󰍭 text="Microphone muted"
	args=()
else
	icon=󰕾 text="$percent%"
	((percent < 50)) && icon=󰖀
	((percent == 0)) && icon=󰕿
	[[ $state == *MUTED* ]] && icon=󰝟 text="Muted"
	args=(-h "int:value:$percent")
fi

urgency=normal
[[ $state == *MUTED* ]] && urgency=low

notify-send -a volume -u "$urgency" -t 1500 -h string:x-dunst-stack-tag:volume "${args[@]}" "$icon  $text"
