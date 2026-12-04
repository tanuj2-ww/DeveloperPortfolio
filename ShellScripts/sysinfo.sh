#!/bin/bash
# Author: Tanuj Maan

echo "======================================"
echo "System Information Report"
echo "Name: Tanuj Maan"
echo "Roll No: 2601660031"
echo "Date: $(date)"
echo "======================================"

echo "CPU Model:"
lscpu | grep "Model name" | cut -d: -f2 | xargs

echo "CPU Cores:"
lscpu | grep "^CPU(s):" | awk '{print $2}'

echo "Memory:"
free -h | awk '/Mem:/ {print "Total: "$2"\nUsed: "$3}'

echo "Top 3 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -4

echo "======================================"
echo "Report generated successfully."
echo "======================================"
