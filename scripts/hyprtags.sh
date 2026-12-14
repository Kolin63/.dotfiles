#!/usr/bin/env bash

file="$HOME/.cache/hyprtags.txt"

while true; do
  [[ ! -f "$file" ]] && continue
  cat "$file"
  echo ""
  inotifywait -qq --event modify "${file}"
done
