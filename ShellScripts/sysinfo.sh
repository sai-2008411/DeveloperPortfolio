#!/bin/bash
# Author: Sai Rudra Sharma
NAME="Sai Rudra Sharma"
ROLL="CHANGE_ME"

echo "=============================================="
echo "System Report | $NAME | Roll No: $ROLL | $(date)"
echo "=============================================="
echo "CPU Model : $(lscpu | grep 'Model name' | sed 's/Model name:[[:space:]]*//')"
echo "CPU Cores : $(nproc)"
echo "Memory (Total / Used): $(free -h | awk '/Mem:/ {print $2 " / " $3}')"
echo "Top 3 processes by CPU usage:"
ps aux | sort -nrk 3,3 | head -3 | awk '{print "  " $11 "  (CPU: " $3 "%)"}'
echo "=============================================="
echo "Report generated successfully."
