#!/bin/bash

echo "========================================="
echo "       SERVER PERFORMANCE STATS"
echo "========================================="
echo

#OS version

echo "OS VERSION"
grep pretty_name /etc/os-release | cut -d= -f2 | tr -d '"'

#Uptime
echo "UPTIME"
uptime -p
echo

#Load Average
echo "LOAD AVERAGE"
uptime | awk -F'load average:' '{ print $2 }' | '{print $2}'


#CPU usage
echo "total CPU Usage:"
top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1"%"}'

#Memory Usage
echo "Memory Usage:"
free -m | awk 'NR==2 {
    used=$3
    free=$4
    total=$2
    used_perc=($3/$2)*100
    free_perc=($4/$2)*100
    printf "Total: %d MB\nUsed: %d MB (%.2f%%)\nFree: %d MB (%.2f%%)\n", total, used, used_perc, free, free_perc
}'
echo

# Disk Usage
echo "Disk Usage:"
df -h / | awk 'NR==2 {
    print "Total: " $2 "\nUsed: " $3 " (" $5 ")\nFree: " $4
}'
echo

#CPU consuming process
echo  "Top5 process by CPU usage:"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
echo

#Memory-consuming process
echo "Top 5 process by Memory Usage"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6
echo

#logged in users
echo "Logged in users:"
who
echo

