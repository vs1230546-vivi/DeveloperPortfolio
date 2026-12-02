
#!/bin/bash

# Author: Vipul Sharma
# Roll Number: 2601730214
# Purpose: Generate System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Vipul Sharma"
echo "Roll Number: 2601730214"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION"
CPU_MODEL=$(awk -F: '/model name/ {gsub(/^ +/, "", $2); print $2; exit}' /proc/cpuinfo)
CPU_CORES=$(nproc)

echo "CPU Model: $CPU_MODEL"
echo "Number of Cores: $CPU_CORES"

echo "------------------------------------------"
echo "MEMORY INFORMATION"

free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'

echo "------------------------------------------"
echo "TOP 3 PROCESSES BY CPU USAGE"

ps aux --sort=-%cpu | head -n 4

echo "------------------------------------------"
echo "Report generated successfully."
echo "=========================================="
