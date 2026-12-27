#!/usr/bin/env bash
# Clicks the button on the first task many times and counts the results.
# Ends with an error if any click failed, so other commands can react to it.
# Usage: ./scripts/click.sh 100
total="${1:-100}"
url="${APP_URL:-http://localhost:8080}"
ok=0
failed=0
sleep 3 # gives Kubernetes a moment to finish removing old pods
for ((i = 0; i < total; i++)); do
  code=$(curl -s -o /dev/null -w "%{http_code}" -X POST "$url/complete/0")
  if [ "$code" = "200" ]; then ok=$((ok + 1)); else failed=$((failed + 1)); fi
done
echo "Worked: $ok"
echo "Failed: $failed"
[ "$failed" -eq 0 ]
