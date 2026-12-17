Terminal Automation Using Bash Scripting
Automates project setup and system health checks using zsh.
Project Structure
scripts/01_create_structure.sh - Task 1: mkdir -p, touch, echo, idempotent
scripts/02_health_monitor.sh - Task 2: df, ps, thresholds, exit codes
scripts/03_main.sh - Task 3 and 4: functions, validation, trap
lib/utils.sh - Shared functions: log_msg
screenshots/ - Proof of execution
output/ - Generated demo project
logs/ - Run logs
How to Run
chmod +x scripts/*.sh
zsh scripts/03_main.sh ./output/demo
echo "Last exit code: $?"
zsh scripts/02_health_monitor.sh
Logic Explained
Directory Creation (Task 1)
mkdir -p creates nested dirs without error if they exist. That is idempotent.
if test checks if file exists before creating, so we do not overwrite.
date timestamp makes unique log files for each run.
System Health Monitor (Task 2)
Captures df -h for disk, ps for memory, sysctl for CPU, uptime for uptime.
if test compares usage against 80 percent threshold.
Exits 0 if healthy, 1 if over threshold. Check with echo $?.
Functions (Task 3)
lib/utils.sh holds log_msg function.
Other scripts source it with: source lib/utils.sh
Functions use local variables and take $1 arguments, for example run_setup target.
Validation and Safety (Task 4)
set -euo pipefail means exit on error, error on unset var, fail on pipe error.
Validates args: if $# is less than 1, show Usage and exit 2.
trap handles Ctrl+C and cleans up.
Results Achieved
Idempotent structure creation - running twice does not duplicate or error
Health report prints disk, memory, CPU, uptime and top 5 processes
Functions reused across scripts via sourcing
Invalid input rejected with clear error and exit code
Logs written to logs/run.log with timestamps
Completion Checklist
Task 1 - Directory automation done
Task 2 - Health monitor done
Task 3 - Functions and sourcing done
Task 4 - Validation, trap, set -euo pipefail done
Task 5 - Docs and screenshots done
