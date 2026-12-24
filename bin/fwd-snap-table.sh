#!/usr/bin/env sh
set -eu
db="${1:?missing sqlite db path}"
printf '| host | port | status |\n| --- | --- | --- |\n'
sqlite3 -separator '|' "$db" "SELECT host, port, status FROM snapshots;" \
  | while IFS='|' read -r host port status; do
      printf '| %s | %s | %s |\n' "$host" "$port" "$status"
    done