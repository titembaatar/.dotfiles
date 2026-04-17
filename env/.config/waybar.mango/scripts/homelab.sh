#!/usr/bin/env bash

NODES=(
	# ip:name
	"10.0.0.10:nas"
	"10.0.0.11:worker1"
	"10.0.0.12:worker2"
	"10.0.0.13:worker3"
	"10.0.0.19:backup"
)

TOOLTIP=""

for node in "${NODES[@]}"; do
	ip=${node%:*}
	STATUS="off"
	ping -c 1 -W 2 "$ip" && STATUS="on"
	TOOLTIP+="${node#*:}\t| $ip | $STATUS"
	[[ $node != "${NODES[-1]}" ]] && TOOLTIP+="\n"
done

printf '{"class": "%s", "tooltip": "%s"}' "$STATUS" "$TOOLTIP"
