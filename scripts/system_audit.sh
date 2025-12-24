#!/bin/bash

# ===============================
# System Audit Script
# Project 5 - SysAdmin Automation
# ===============================

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_DIR="../reports"
LOG_DIR="../logs"

REPORT_FILE="$REPORT_DIR/system_report_$DATE.txt"
LOG_FILE="$LOG_DIR/audit.log"

mkdir -p "$REPORT_DIR" "$LOG_DIR"

echo "System Audit Started: $(date)" >> "$LOG_FILE"

# ===============================
# SYSTEM INFO
# ===============================
{
echo "==============================="
echo " SYSTEM INFORMATION"
echo "==============================="
hostname
uname -a
uptime
} >> "$REPORT_FILE"

# ===============================
# CPU & MEMORY
# ===============================
{
echo ""
echo "==============================="
echo " CPU & MEMORY"
echo "==============================="
echo "CPU Load:"
uptime
echo ""
echo "Memory Usage:"
free -h
} >> "$REPORT_FILE"

# ===============================
# DISK USAGE
# ===============================
{
echo ""
echo "==============================="
echo " DISK USAGE"
echo "==============================="
df -h
} >> "$REPORT_FILE"

# ===============================
# USERS & LOGINS
# ===============================
{
echo ""
echo "==============================="
echo " USERS & LOGINS"
echo "==============================="
echo "Currently logged users:"
who
echo ""
echo "Last logins:"
last -a | head -n 5
} >> "$REPORT_FILE"

# ===============================
# SERVICES CHECK
# ===============================
{
echo ""
echo "==============================="
echo " SERVICES STATUS"
echo "==============================="
for service in ssh cron; do
    systemctl is-active $service &>/dev/null \
        && echo "$service: ACTIVE" \
        || echo "$service: INACTIVE"
done
} >> "$REPORT_FILE"

# ===============================
# FINISH
# ===============================
echo "" >> "$REPORT_FILE"
echo "Audit completed at $(date)" >> "$REPORT_FILE"
echo "Audit completed successfully" >> "$LOG_FILE"

echo "✔ System audit completed"
echo "📄 Report generated: $REPORT_FILE"
