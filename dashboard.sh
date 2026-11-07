#!/bin/bash
# dashboard.sh - Menu-driven Linux Administration & Automation Toolkit

LOGDIR="sample_logs"
mkdir -p "$LOGDIR"

show_menu() {
    echo
    echo "===== Linux Administration & Automation Toolkit ====="
    echo "1. System Monitoring Report"
    echo "2. Run Backup"
    echo "3. Analyze Logs"
    echo "4. Full Status Report"
    echo "5. Exit"
}

while true; do
    show_menu
    read -p "Choice: " choice
    case $choice in
        1)
            ./monitor.sh
            ;;
        2)
            read -p "Source dir: " s
            read -p "Destination dir: " d
            ./backup.sh "$s" "$d"
            ;;
        3)
            read -p "Log file: " l
            ./log_analyzer.sh "$l"
            ;;
        4)
            ./monitor.sh
            for f in "$LOGDIR"/*.log; do
                if [ -f "$f" ]; then
                    ./log_analyzer.sh "$f"
                fi
            done
            ;;
        5)
            echo "Exiting toolkit"
            break
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done
