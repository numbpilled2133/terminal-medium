#!/usr/bin/env bash
# signal-osc.sh — visualize pulseaudio input as ASCII oscilloscope
# requires: parec (pulseaudio-utils), xxd, gnuplot

set -e
DURATION=${1:-3}  # seconds

echo "[*] recording $DURATION seconds of audio..."
parec --rate=8000 --format=s16le --channels=1   | head -c $((8000 * 2 * DURATION))   | xxd -c2   | awk '{printf "%s\n", $2}'   | gnuplot -p -e "set terminal dumb size 80,25; set title 'audio waveform ($DURATION sec)'; plot '<cat' with lines notitle"
