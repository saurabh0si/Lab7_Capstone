#!/bin/bash
# monitor.sh - shows CPU, memory and disk usage
# usage: ./monitor.sh [cpu_limit] [mem_limit] [disk_limit]

cpu_limit=${1:-80}
mem_limit=${2:-80}
disk_limit=${3:-80}

echo "===== System Monitoring Report ====="
echo "Host : $(hostname)"
echo "Date : $(date)"
echo

# CPU usage (vmstat gives idle % in the 15th column)
cpu_idle=$(vmstat 1 2 | tail -1 | awk '{print $15}')
cpu_used=$((100 - cpu_idle))
echo "CPU usage    : $cpu_used %"
if [ $cpu_used -ge $cpu_limit ]; then
    echo "WARNING: CPU usage is high!"
fi

# Memory usage
mem_total=$(free -m | awk '/Mem:/ {print $2}')
mem_used=$(free -m | awk '/Mem:/ {print $3}')
mem_percent=$((mem_used * 100 / mem_total))
echo "Memory usage : $mem_used MB / $mem_total MB ($mem_percent %)"
if [ $mem_percent -ge $mem_limit ]; then
    echo "WARNING: Memory usage is high!"
fi

# Disk usage of root partition
disk_percent=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk usage   : $disk_percent % (root partition)"
if [ $disk_percent -ge $disk_limit ]; then
    echo "WARNING: Disk usage is high!"
fi

echo
echo "Top 5 processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -6
echo "===================================="
