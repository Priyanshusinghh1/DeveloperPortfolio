#!/bin/bash

echo "===================================="
echo "       SYSTEM INFORMATION REPORT"
echo "===================================="
echo "Name: Priyanshu Singh"
echo "Roll Number: 2601010191"
echo "Date: $(date)"
echo ""

echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo ""
echo "CPU Cores:"
lscpu | grep "^Core(s) per socket"

echo ""
echo "Total and Used Memory:"
free -h

echo ""
echo "Top 3 CPU Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
