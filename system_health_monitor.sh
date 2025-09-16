#!/bin/bash

# ==============================
# System Health Monitoring Script
# ==============================

# Thresholds
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=300

LOG_FILE="/var/log/system_health.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Function to log messages
log_message() {
  echo "[$DATE] $1" | tee -a $LOG_FILE
}

# Check CPU usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
CPU_USAGE_INT=${CPU_USAGE%.*}
if [ "$CPU_USAGE_INT" -gt "$CPU_THRESHOLD" ]; then
  log_message "⚠️ High CPU Usage: ${CPU_USAGE_INT}%"
fi

# Check Memory usage
MEM_USAGE=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')
if [ "$MEM_USAGE" -gt "$MEM_THRESHOLD" ]; then
  log_message "⚠️ High Memory Usage: ${MEM_USAGE}%"
fi

# Check Disk usage
DISK_USAGE=$(df / | awk 'END{print $5}' | sed 's/%//')
if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
  log_message "⚠️ High Disk Usage: ${DISK_USAGE}%"
fi
