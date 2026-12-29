#!/usr/bin/env bash
# CPU and GPU temperature for waybar. Prints nothing if neither sensor exists,
# which hides the module. Numbers turn amber when warm and red when hot, and the
# thermometer follows the worst of the two. A lightning bolt means the performance
# power profile is on.

profile=$(busctl get-property net.hadess.PowerProfiles /net/hadess/PowerProfiles \
	net.hadess.PowerProfiles ActiveProfile 2>/dev/null)

sensors 2>/dev/null | awk -v profile="$profile" '
	/^Tctl:/ { cpu = int($2) }
	/^junction:/ { gpu = int($2) }
	function span(color, text) { return "<span color=\"" color "\">" text "</span>" }
	function part(name, temp, warm, hot,   level) {
		level = (temp >= hot) ? 2 : (temp >= warm) ? 1 : 0
		if (level > worst) worst = level
		return span("#7C9EAD", name) " " (level ? span(colors[level], temp "°") : temp "°") " "
	}
	BEGIN { colors[0] = "#69F0AE"; colors[1] = "#FFD740"; colors[2] = "#FF5252"; worst = 0 }
	END {
		if (cpu) out = part("cpu", cpu, 75, 85)
		if (gpu) out = out part("gpu", gpu, 90, 100)
		if (out && profile ~ /performance/) out = out span("#FFD740", "󱐋") " "
		if (out) print span(colors[worst], "  ") out
	}'
