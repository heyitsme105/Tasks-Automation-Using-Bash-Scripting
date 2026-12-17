#!/usr/bin/env zsh
set -euo pipefail
source lib/utils.sh
DISK_THRESHOLD=80
MEM_THRESHOLD=80
DISK_USAGE=$(df -h / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')
MEM_USAGE=$(ps -A -o %mem | awk '{s+=$1} END {printf "%.0f", s}')
CPU_COUNT=$(sysctl -n hw.ncpu)
UPTIME_INFO=$(uptime)
echo "=== System Health Report - $(date) ==="
echo "Disk Usage: $DISK_USAGE%"
echo "Memory Usage: $MEM_USAGE%"
echo "CPU Cores: $CPU_COUNT"
echo "Uptime: $UPTIME_INFO"
echo "Top Processes:"
ps aux | sort -nr -k 3 | head -5
STATUS=0
if [[ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]]; then
  log_msg "WARN" "Disk usage high"
  STATUS=1
else
  log_msg "INFO" "Disk OK"
fi
if [[ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]]; then
  log_msg "WARN" "Memory usage high"
  STATUS=1
else
  log_msg "INFO" "Memory OK"
fi
echo "Exit code: $STATUS"
exit $STATUS
