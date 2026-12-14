#!/bin/bash
# Network connectivity test

{
echo "Ping 8.8.8.8 (5 packets):"
ping -c 5 8.8.8.8
echo ""
echo "Ping google.com (5 packets):"
ping -c 5 google.com
echo ""
echo "DNS resolution for github.com:"
nslookup github.com
} > connectivity_report.txt 2>&1
