#!/usr/bin/env bash
# packet-pulse.sh — watch network packets as a living bar graph
# requires: tcpdump, bat (or cat)

set -e
INTERFACE=${1:-wlan0}

echo "[*] listening on $INTERFACE — one █ per packet"
echo "[*] ctrl+c to stop"
echo ""

sudo tcpdump -i "$INTERFACE" -nn -q 2>/dev/null | while read line; do
  printf '█'
done
