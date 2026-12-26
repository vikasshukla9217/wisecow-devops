
#!/bin/bash

# System Health Monitoring Script

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

echo "================================"
echo "       SYSTEM HEALTH CHECK"
echo "================================"

# Check CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d. -f1)

echo "CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "WARNING: High CPU Usage!"
else
    echo "CPU Usage is Normal"
fi

echo "--------------------------------"

# Check Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "WARNING: High Memory Usage!"
else
    echo "Memory Usage is Normal"
fi

echo "--------------------------------"

# Check Disk Usage
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | cut -d% -f1)

echo "Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "WARNING: High Disk Usage!"
else
    echo "Disk Usage is Normal"
fi

echo "--------------------------------"

# Check Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"

echo "================================"
echo "       CHECK COMPLETED"
echo "================================"

