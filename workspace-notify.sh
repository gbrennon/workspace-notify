#!/usr/bin/env bash

i3-msg -t subscribe -m '["workspace"]' | while IFS= read -r line; do
  change=$(echo "$line" | jq -r '.change // empty')

  [[ "$change" != "urgent" ]] && continue

  name=$(echo "$line" | jq -r '.current.name // empty')
  notify-send "i3 Urgent" "Workspace $name needs attention"
done
