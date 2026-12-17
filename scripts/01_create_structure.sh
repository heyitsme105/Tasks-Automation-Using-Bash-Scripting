#!/usr/bin/env zsh
set -euo pipefail
source lib/utils.sh
BASE_DIR="${1:-$PWD/output/project}"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
log_msg "INFO" "Creating structure in: $BASE_DIR"
mkdir -p "$BASE_DIR"/src "$BASE_DIR"/docs "$BASE_DIR"/tests "$BASE_DIR"/logs
if [[ ! -f "$BASE_DIR/README.txt" ]]; then
  echo "Project created on $TIMESTAMP" > "$BASE_DIR/README.txt"
  log_msg "INFO" "Created README.txt"
else
  log_msg "INFO" "README.txt already exists, skipping"
fi
touch "$BASE_DIR/logs/app_$TIMESTAMP.log"
echo "Log started at $TIMESTAMP" > "$BASE_DIR/logs/app_$TIMESTAMP.log"
echo "Config generated at $TIMESTAMP" > "$BASE_DIR/src/config.txt"
log_msg "INFO" "Structure created successfully"
echo "Done! Check: $BASE_DIR"
