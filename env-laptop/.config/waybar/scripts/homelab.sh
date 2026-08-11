#!/usr/bin/env bash

NODES=(10.10.0.10:nas 10.10.0.11:worker1)
TOOLTIP=""
CLASS="on"

for node in "${NODES[@]}"; do
	ip=${node%:*}
	status="on"

	if ! ping -c 1 -W 2 "$ip" &>/dev/null; then
		status="off"
		CLASS="off"
	fi

	TOOLTIP+="${node#*:}\t| $ip | $status"
	[[ $node != "${NODES[-1]}" ]] && TOOLTIP+="\n"
done

printf '{"class": "%s", "tooltip": "%s"}' "$CLASS" "$TOOLTIP"
