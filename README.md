# Linux System Administration and Automation Toolkit

Lab 7 Capstone - Linux Systems.

## Files
- monitor.sh : CPU, memory and disk usage report
- backup.sh : backup and restore of a directory
- log_analyzer.sh : error and warning summary of a log file
- dashboard.sh : menu to run all the scripts
- sample_logs/ : sample log files for testing

## How to run
```
chmod +x *.sh
./dashboard.sh
```

## Examples
```
./monitor.sh 80 80 80
./backup.sh ~/Lab7_Capstone/sample_logs ~/backups
./backup.sh -r ~/backups/<archive>.tar.gz ~/restored
./log_analyzer.sh sample_logs/system.log
```
