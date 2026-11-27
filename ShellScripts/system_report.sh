#!/bin/bash

# System Report Script
# This script displays basic system information.

echo "================================"
echo "       SYSTEM REPORT"
echo "================================"

echo ""
echo "1. Current Date and Time:"
date

echo ""
echo "2. Logged-in User:"
whoami

echo ""
echo "3. Computer Name:"
hostname

echo ""
echo "4. Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "5. CPU Information:"
lscpu | grep "Model name"

echo ""
echo "6. Memory Information:"
free -h

echo ""
echo "7. Disk Usage:"
df -h /

echo ""
echo "8. Home Directory:"
pwd

echo ""
echo "================================"
echo "       REPORT COMPLETED"
echo "================================"
