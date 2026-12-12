#!/bin/bash

REPORT="$HOME/OS_Project/system_report.txt"

echo "SYSTEM INFORMATION REPORT" > "$REPORT"
echo "------------------------" >> "$REPORT"

echo "Current User:" >> "$REPORT"
whoami >> "$REPORT"

echo "Date and Time:" >> "$REPORT"
date >> "$REPORT"

echo "Hostname:" >> "$REPORT"
hostname >> "$REPORT"

echo "Current Directory:" >> "$REPORT"
pwd >> "$REPORT"

echo "Disk Usage:" >> "$REPORT"
df -h >> "$REPORT"

echo "Memory Usage:" >> "$REPORT"
free -h >> "$REPORT"

echo "Running Processes:" >> "$REPORT"
ps >> "$REPORT"

echo "Report saved successfully."
cat "$REPORT"
