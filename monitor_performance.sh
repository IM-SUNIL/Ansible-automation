#!/bin/bash

LOG_FILE="/var/log/system_performance_$(date +%Y%m%d).log"

log_output() {
    echo "$1"
}

log_output "=================================================================="
log_output " System Performance Snapshot"
log_output " Timestamp: $(date)"
log_output "=================================================================="
log_output ""

log_output "--- System Load Average & Uptime ---"
log_output "$(uptime)"
log_output ""

log_output "--- Overall CPU & Memory State ---"
top_output=$(top -b -n 1 | head -n 5)
log_output "$top_output"
log_output ""

log_output "--- Top 10 Processes by CPU Usage ---"
log_output "USER       PID      %CPU   %MEM   COMMAND"
ps aux | sort -rn -k 3 | head -n 10 | awk '{printf "%-10s %-8s %-6s %-6s %-30s\n", $1, $2, $3, $4, substr($11,1,30)}' | while read line; do log_output "$line"; done
log_output ""

log_output "--- Top 10 Processes by Memory Usage ---"
log_output "USER       PID      %CPU   %MEM   COMMAND"
ps aux | sort -rn -k 4 | head -n 10 | awk '{printf "%-10s %-8s %-6s %-6s %-30s\n", $1, $2, $3, $4, substr($11,1,30)}' | while read line; do log_output "$line"; done
log_output ""

log_output "=================================================================="
log_output " Snapshot Complete."
