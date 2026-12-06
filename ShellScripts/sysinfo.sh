
#!/bin/bash

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo "Name: Kriti Kumari"
echo "Roll Number: 2601010305"
echo "Date: $(date)"

echo ""
echo "CPU Information:"
lscpu | grep "Model name" | head -1

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Top 3 CPU Consuming Processes:"
ps aux --sort=-%cpu | head -4

echo ""
echo "================================"
echo "        END OF REPORT"
echo "================================"
