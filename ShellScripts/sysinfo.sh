#!/bin/bash
# sysinfo.sh - prints basic system information
echo "===== System Info ====="
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"
echo "Disk usage:"
df -h /
echo "Memory:"
free -h
