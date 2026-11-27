#!/bin/bash

# Author: vansh verma
# Roll Number: 2601730416
# Purpose: Generate a system information report

echo "================================================"
echo "          SYSTEM INFORMATION REPORT"
echo "================================================"
echo "Name: vansh verma"
echo "Roll Number: 2601730416"
echo "Date: $(date)"
echo "------------------------------------------------"

echo ""
echo "1. CPU INFORMATION"

cpu_model=$(lscpu | awk -F: '/Model name:/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
cpu_cores=$(lscpu | awk -F: '/^Core\(s\) per socket:/ {cores=$2} /^Socket\(s\):/ {sockets=$2} END {gsub(/[ \t]/, "", cores); gsub(/[ \t]/, "", sockets); print cores*sockets}')

echo "CPU Model: $cpu_model"
echo "Number of Cores: $cpu_cores"

echo ""
echo "2. MEMORY INFORMATION"

free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "3. TOP 3 PROCESSES BY CPU USAGE"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "================================================"
echo "Report generated successfully."
echo "================================================"
