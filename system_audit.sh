#!/bin/bash

# ===============================
# CONFIGURACIÓN
# ===============================
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
REPORT_DIR="$BASE_DIR/reports"
LOG_DIR="$BASE_DIR/logs"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/system_report_$DATE.txt"
LOG_FILE="$LOG_DIR/audit.log"

EMAIL="kevin.agp.sec@gmail.com"   # <-- CAMBIA ESTO

# ===============================
# CREAR DIRECTORIOS
# ===============================
mkdir -p "$REPORT_DIR" "$LOG_DIR"

# ===============================
# COLORES
# ===============================
BLUE="\e[34m"
GREEN="\e[32m"
RED="\e[31m"
RESET="\e[0m"

# ===============================
# LOG
# ===============================
echo "[$(date)] Audit started" >> "$LOG_FILE"

# ===============================
# REPORTE
# ===============================
{
echo "==============================="
echo " SYSTEM AUDIT REPORT"
echo " Host: $(hostname)"
echo " Date: $(date)"
echo "==============================="
echo

echo "---- SYSTEM INFO ----"
uname -a
echo

echo "---- UPTIME ----"
uptime
echo

echo "---- CPU ----"
lscpu | grep "Model name"
echo

echo "---- MEMORY ----"
free -h
echo

echo "---- DISK ----"
df -h /
echo

echo "---- ACTIVE USERS ----"
who
echo

echo "---- LAST LOGINS ----"
last -a | head -n 5
echo

echo "---- SERVICES ----"
for service in ssh cron; do
    systemctl is-active "$service" &>/dev/null \
        && echo "$service: ACTIVE" \
        || echo "$service: INACTIVE"
done
echo

echo "---- OPEN PORTS ----"
ss -tuln | head -n 10
echo

echo "==============================="
echo " Audit completed successfully"
echo "==============================="
} >> "$REPORT_FILE"

# ===============================
# PDF
# ===============================
pandoc "$REPORT_FILE" -o "${REPORT_FILE%.txt}.pdf"

# ===============================
# MAIL
# ===============================
mail -s "System Audit Report - $(hostname)" "$EMAIL" < "$REPORT_FILE"

# ===============================
# FIN
# ===============================
echo "[$(date)] Audit completed" >> "$LOG_FILE"

echo -e "${GREEN}✔ Report generated:${RESET} $REPORT_FILE"
echo -e "${GREEN}✔ PDF created:${RESET} ${REPORT_FILE%.txt}.pdf"
echo -e "${GREEN}✔ Email sent to:${RESET} $EMAIL"

