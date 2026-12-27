#!/usr/bin/env bash
set -euo pipefail

BACKENDS=("10.0.10.204" "10.0.10.14" "10.0.10.193")
LOG_FILE="/var/log/backend-health.log"

while true; do
  timestamp=$(date -u '+%Y-%m-%d %H:%M:%S UTC')
  for ip in "${BACKENDS[@]}"; do
    status=$(curl -s -o /dev/null -w '%{http_code}' --max-time 3 "http://$ip/" || echo "000")
    if [ "$status" = "200" ]; then
      echo "[$timestamp] OK - Backend $ip is healthy (HTTP $status)" | sudo tee -a "$LOG_FILE"
    else
      echo "[$timestamp] ALERT - Backend $ip FAILED (HTTP $status)" | sudo tee -a "$LOG_FILE"
    fi
  done
  sleep 30
done
