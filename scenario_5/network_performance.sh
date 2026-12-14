#!/bin/bash

# Network Performance Test

SERVER=${1:-127.0.0.1}

# Create report file
echo "Network Performance Report" > performance_report.txt
echo "Date: $(date)" >> performance_report.txt
echo "Server: $SERVER" >> performance_report.txt
echo "Required package: iperf3 (sudo apt install iperf3)" >> performance_report.txt

# Start iperf3 server for localhost test
if [ "$SERVER" = "127.0.0.1" ]; then
    iperf3 -s > /dev/null 2>&1 &
    PID=$!
    sleep 2
fi

# 1. Test Bandwidth
echo "" >> performance_report.txt
echo "1. Bandwidth Test:" >> performance_report.txt
iperf3 -c "$SERVER" -t 10 >> performance_report.txt 2>&1

# 2. Test Latency
echo "" >> performance_report.txt
echo "2. Latency Test:" >> performance_report.txt
ping -c 10 "$SERVER" >> performance_report.txt 2>&1

# 3. Test Jitter and Packet Loss
echo "" >> performance_report.txt
echo "3. Jitter and Packet Loss Test:" >> performance_report.txt
iperf3 -c "$SERVER" -u -b 10M -t 10 >> performance_report.txt 2>&1

# Stop the iperf3 server
if [ -n "$PID" ]; then
    kill "$PID" 2>/dev/null
fi
