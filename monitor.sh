#!/bin/bash

# ==========================================
# Server Health Monitoring Script
# Author: Seth
# Purpose: Monitor Linux server health
# ==========================================

LOG_FILE="logs/health.log"


print_header() {
    echo "=====================================" | tee -a "$LOG_FILE"
    echo "      SERVER HEALTH REPORT" | tee -a "$LOG_FILE"
    echo "=====================================" | tee -a "$LOG_FILE"
    echo "Date: $(date)" | tee -a "$LOG_FILE"
    echo "-------------------------------------" | tee -a "$LOG_FILE"
}

check_disk() {
    echo "" | tee -a "$LOG_FILE"
    echo "Disk Usage:" | tee -a "$LOG_FILE"
    df -h | tee -a "$LOG_FILE"

    DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

    if [ "$DISK_USAGE" -ge 80 ]; then
        echo "WARNING: Disk usage is ${DISK_USAGE}%" | tee -a "$LOG_FILE"
    fi
}

check_memory() {
    echo "" | tee -a "$LOG_FILE"
    echo "Memory Usage:" | tee -a "$LOG_FILE"
    free -h | tee -a "$LOG_FILE"

    AVAILABLE_MEMORY=$(free -m | awk 'NR==2 {print $7}')

    if [ "$AVAILABLE_MEMORY" -lt 200 ]; then
        echo "WARNING: Available memory is below 200MB" | tee -a "$LOG_FILE"
    fi
}

check_cpu() {
    echo "" | tee -a "$LOG_FILE"
    echo "CPU Load:" | tee -a "$LOG_FILE"

    uptime | tee -a "$LOG_FILE"

    LOAD=$(uptime | awk -F'load average:' '{print $2}' | cut -d',' -f1 | xargs)

    if [ "$(printf "%.0f" "$LOAD")" -ge 2 ]; then
        echo "WARNING: CPU load is high: $LOAD" | tee -a "$LOG_FILE"
    fi
}

check_ssh_service() {
    echo "" | tee -a "$LOG_FILE"
    echo "SSH Service Status:" | tee -a "$LOG_FILE"

    SSH_STATUS=$(systemctl is-active ssh)
   
    echo "$SSH_STATUS" | tee -a "$LOG_FILE"

    if [ "$SSH_STATUS" != "active" ]; then
        echo "WARNING: SSH service is not active!" | tee -a "$LOG_FILE"
    fi
}

print_header
check_disk
check_memory
check_cpu
check_ssh_service
