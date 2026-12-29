#!/usr/bin/env bash
# Health of self-hosted services, from the status page whose address is in
# ~/.config/statusboard/url. Shows nothing if that file doesn't exist.
#
# Usage: services.sh         print status as JSON for waybar
#        services.sh open    open the page

url=$(cat "${XDG_CONFIG_HOME:-$HOME/.config}/statusboard/url" 2>/dev/null) || exit 0
[[ $1 == open ]] && exec xdg-open "$url"

# shellcheck disable=SC2016
curl -sf -m 5 "${url%/}/status.json" 2>/dev/null | jq -nc '
  def out($color; $count; $tooltip): {text: "<span color=\"\($color)\"> 󰒋 </span>\($count)", tooltip: ($tooltip | @html)};
  def line: "\(.name): \(.reason)";
  (try input catch null) as $data
  | if $data == null then out("#7C9EAD"; "? "; "The status page is not answering")
    elif now - $data.generatedAt / 1000 > 180 then out("#7C9EAD"; "? "; "The status page has no fresh data")
    else
      ($data.hosts | map(select(.status == "down").id)) as $dead
      | ($data.hosts + $data.services) as $all
      # A dead machine is one problem, not one for each service on it
      | ($all | map(select(IN(.status; "warn", "down", "unknown") and ((.status == "unknown" and IN(.host; $dead[])) | not)))) as $bad
      | ($bad | map(select(.status == "down"))) as $down
      | ([$all[] | select(.status == "ok") | . as $x | (.events // [])[] | select(.status != "unknown") | {name: $x.name, from, reason}] | sort_by(-.from)[:5]
          | map("\(.from / 1000 | strflocaltime("%H:%M")) \(line)")) as $earlier
      | (if $bad == [] then ["Everything is running"] else ($down + ($bad - $down) | map(line)) end
          + if $earlier == [] then [] else ["", "Earlier"] + $earlier end | join("\n")) as $tooltip
      | if $down != [] then out("#FF5252"; "\($bad | length) "; $tooltip)
        elif $bad != [] then out("#FFD740"; "\($bad | length) "; $tooltip)
        else out("#69F0AE"; ""; $tooltip) end
    end'
