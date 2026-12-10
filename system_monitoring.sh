#!/bin/bash

echo "TechNova System Monitor"

echo ""
echo "1. System Information"
hostname
uname -a

echo ""
echo "2. Current Date and Time"
date

echo ""
echo "3. Logged-in Users"
who

echo ""
echo "4. Running Processes"
ps aux --sort=-%cpu | head -n 6

echo ""
echo "5. Disk Usage"
df -h

echo ""
echo "6. Directory Usage"
du -sh /opt/TechNova 2>/dev/null

echo ""
echo "Monitoring completed successfully."
