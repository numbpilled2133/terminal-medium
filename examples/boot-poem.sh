#!/usr/bin/env bash
# boot-poem.sh — read /proc/stat btime and write a poem about when your machine woke up
set -e

BTIME=$(awk '/btime/ {print $2}' /proc/stat)
BOOT_ISO=$(date -d @"$BTIME" '+%A, %B %d %Y at %H:%M')
UPTIME=$(awk '{printf "%d hours %d minutes", int($1/3600), int(($1%3600)/60)}' /proc/uptime)

cat << POEM

your machine woke up on $BOOT_ISO
it has been running for $UPTIME
in that time it has:
  • made zero decisions you didn't ask for
  • kept every secret you gave it
  • never once complained

you could learn from this

POEM
