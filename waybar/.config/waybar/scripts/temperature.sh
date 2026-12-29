#!/usr/bin/env bash
# CPU and GPU temperature for waybar. Prints nothing if neither sensor exists,
# which hides the module.

sensors 2>/dev/null | awk '
	/^Tctl:/ { cpu = int($2) }
	/^junction:/ { gpu = int($2) }
	function part(name, temp) { return "<span color=\"#7C9EAD\">" name "</span> " temp "° " }
	END {
		if (cpu) out = part("cpu", cpu)
		if (gpu) out = out part("gpu", gpu)
		if (out) print "<span color=\"#FF6E40\">  </span>" out
	}'
