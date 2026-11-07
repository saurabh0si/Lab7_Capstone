#!/bin/bash
# log_analyzer.sh - counts errors and warnings in a log file
# usage: ./log_analyzer.sh <logfile>

logfile=$1

if [ -z "$logfile" ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

if [ ! -f "$logfile" ]; then
    echo "Error: file $logfile not found"
    exit 1
fi

total=$(wc -l < "$logfile")

echo "===== Log Analysis Report ====="
echo "File        : $logfile"
echo "Total lines : $total"

if [ $total -eq 0 ]; then
    echo "The log file is empty. Errors found: 0"
    exit 0
fi

errors=$(grep -ciE "error|critical|fail" "$logfile")
warnings=$(grep -ci "warning" "$logfile")
info=$(grep -c "INFO" "$logfile")

echo "Errors      : $errors"
echo "Warnings    : $warnings"
echo "Info        : $info"

if [ $errors -gt 0 ]; then
    echo
    echo "Error lines:"
    grep -iE "error|critical|fail" "$logfile"

    echo
    echo "Most repeated error messages:"
    grep -iE "error|critical|fail" "$logfile" | awk '{$1=""; $2=""; print}' | sort | uniq -c | sort -rn | head -3
fi
echo "==============================="
