#!/bin/bash

# System Health Monitor Script

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
MEM_USAGE=$(free | awk '/Mem/{printf("%.2f"), $3/$2*100}')
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

LOG_FILE="/tmp/system_health.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "$TIMESTAMP - CPU: $CPU_USAGE% | Memory: $MEM_USAGE% | Disk: $DISK_USAGE%" >> $LOG_FILE

# Alerts
if (( ${CPU_USAGE%.*} > 80 )); then
    echo "ALERT: High CPU usage detected!" | tee -a $LOG_FILE
fi

if (( ${MEM_USAGE%.*} > 80 )); then
    echo "ALERT: High Memory usage detected!" | tee -a $LOG_FILE
fi

if (( $DISK_USAGE > 90 )); then
    echo "ALERT: Disk space critically low!" | tee -a $LOG_FILE
fi

