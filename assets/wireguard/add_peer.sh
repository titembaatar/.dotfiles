#!/usr/bin/env sh

name=$1
pubkey=$2
ip=$3
result=$4
conf=/etc/wireguard/wg0.conf
tag="# $name"

awk -v tag="$tag" '
	function flush() { if (!drop) printf "%s", buf; buf = ""; drop = 0 }
	/^\[Peer\]/ { flush(); inpeer = 1 }
	inpeer { buf = buf $0 "\n"; if ($0 == tag) drop = 1; next }
	{ print }
	END { flush() }
' "$conf" >"$conf.new"

if grep -v '^[[:space:]]*#' "$conf.new" | grep -Fqw "$ip"; then
	echo "$ip is already used in $conf" >&2
	rm -f "$conf.new"
	exit 1
fi

printf '\n[Peer]\n%s\nPublicKey = %s\nAllowedIPs = %s/32\n' "$tag" "$pubkey" "$ip" >>"$conf.new"
cp "$conf" "$conf.bak"
mv "$conf.new" "$conf"

wg-quick strip wg0 >"$conf.stripped"
wg syncconf wg0 "$conf.stripped"
rm -f "$conf.stripped"

printf '%s %s\n' "$(wg show wg0 public-key)" "$(wg show wg0 listen-port)" >"$result"
