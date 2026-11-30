#!/usr/bin/env bash
# Extract the last 15 log lines (with timestamps) of rikkei-course-service
# Usage: bash extract-logs.sh
set -euo pipefail

CONTAINER_NAME="rikkei-course-service"
LINES=15

set -x
# --tail : only the last N lines
# -t     : prefix every line with an RFC3339 timestamp
docker logs --tail "$LINES" -t "$CONTAINER_NAME"
