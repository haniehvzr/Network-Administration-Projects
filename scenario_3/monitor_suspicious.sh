#!/bin/bash

# 1. IPs with more than 100 connections
echo "1. IPs with more than 100 connections:" > security_report.txt
result=$(netstat -ntu | awk 'NR>2 {print $5}' | cut -d: -f1 | sort | uniq -c | sort -nr | awk '$1 > 100')
echo "${result:-None found}" >> security_report.txt

# 2. Failed SSH logins
echo "" >> security_report.txt
echo "2. Failed SSH logins:" >> security_report.txt
result=$(sudo grep -h "Failed password" /var/log/auth.log /var/log/secure 2>/dev/null | grep -v "COMMAND=")
echo "${result:-None found}" >> security_report.txt

# 3. IPs connected to unusual ports (above 10000)
echo "" >> security_report.txt
echo "3. IPs connected to unusual ports (above 10000):" >> security_report.txt

# ports above 10000 that this server is listening on
ports=$(ss -tln | awk 'NR>1 {print $4}' | awk -F: '$NF > 10000 {print $NF}')

result=$(for port in $ports
do
    netstat -ntu | awk '{print $4, $5}' | grep ":$port " | awk '{print $2}' | cut -d: -f1
done | sort -u)
echo "${result:-None found}" >> security_report.txt
