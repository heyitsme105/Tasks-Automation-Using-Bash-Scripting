#!/usr/bin/env zsh
set -euo pipefail
source lib/utils.sh
trap 'log_msg "ERROR" "Interrupted"; exit 130' INT TERM
run_setup() {
  local target="$1"
  log_msg "INFO" "Running setup"
  zsh scripts/01_create_structure.sh "$target"
}
run_health() {
  log_msg "INFO" "Running health check"
  zsh scripts/02_health_monitor.sh
  local code=$?
  echo "Health check exit code was: $code"
  return $code
}
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <project-path>"
  exit 2
fi
TARGET_PATH="$1"
mkdir -p "$(dirname "$TARGET_PATH")"
run_setup "$TARGET_PATH"
run_health || log_msg "WARN" "Health check warnings"
log_msg "INFO" "All tasks completed"
