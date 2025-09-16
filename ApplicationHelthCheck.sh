#!/bin/bash

# ==========================
# Application Health Checker
# ==========================

APP_URL=${1:-"http://localhost:4499"} 
LOG_FILE="/var/log/app_health.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

if [ "$STATUS_CODE" -ge 200 ] && [ "$STATUS_CODE" -lt 300 ]; then
  echo "[$DATE] ✅ Application is UP (HTTP $STATUS_CODE)" | tee -a $LOG_FILE
else
  echo "[$DATE] ❌ Application is DOWN (HTTP $STATUS_CODE)" | tee -a $LOG_FILE
fi
