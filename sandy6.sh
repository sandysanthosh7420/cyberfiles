#!/bin/bash
while true
do
clear
echo "==== SYSTEM MONITOR ====="
echo
echo "CPU USAGE:"
top -bn1 | grep"Cpu(s)"
echo
111
echo "RAM USAGE:"
free -h
echo
echo "DISK USAGE:"
df -h
echo "
echo "TOP 5 MEMORY USING PROCESSES:"
ps aux --sort=-%mem I head -6
echo ""
echo"Refreshing after 5 seconds..
sleep 5
done
