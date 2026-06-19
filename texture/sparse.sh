#!/usr/bin/env bash
# sparse.sh — render file content as 1-bit texture
# usage: sparse.sh <filename>

HEIGHT=${2:-20}
WIDTH=${3:-60}

od -An -tu1 "$1" | tr -s ' ' '\n' | grep . | while read byte; do
  if [ "$byte" -gt 128 ]; then printf '█'; else printf ' '; fi
done | fold -w "$WIDTH" | head -"$HEIGHT"
