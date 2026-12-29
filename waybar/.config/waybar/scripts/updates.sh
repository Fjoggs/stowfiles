#!/usr/bin/env bash
# Pending updates for waybar. Prints "?" when the check itself fails.
# The icon is part of the text, since waybar only hides the module (when up to
# date) if the whole label is empty.

icon="<span color='#FFCB6B'>  </span>"

for attempt in 1 2 3; do
	repo=$(checkupdates --nocolor 2>/dev/null)
	rc=$? # 0 = updates, 2 = none, anything else = failed
	[[ $rc -eq 0 || $rc -eq 2 ]] && break
	[[ $attempt -lt 3 ]] && sleep 10 # network may not be up yet after login
done

if [[ $rc -ne 0 && $rc -ne 2 ]]; then
	jq -nc --arg icon "$icon" '{text: "\($icon)? ", tooltip: "Update check failed, run checkupdates to see why", class: "error"}'
	exit 0
fi

aur=$(command -v yay >/dev/null && yay -Qua --color never 2>/dev/null)

jq -nc --arg icon "$icon" --arg repo "$repo" --arg aur "$aur" '
	def lines: split("\n") | map(select(length > 0));
	def section($name): if length == 0 then empty
		else "\($name) (\(length))\n" + (.[:25] | join("\n"))
			+ (if length > 25 then "\n… and \(length - 25) more" else "" end) end;
	($repo | lines) as $r | ($aur | lines) as $a
	| ($r + $a | length) as $n
	| if $n == 0 then {text: ""}
	  else {text: "\($icon)\($n) ", tooltip: ([($r | section("Repo")), ($a | section("AUR"))] | join("\n\n") | @html)} end'
