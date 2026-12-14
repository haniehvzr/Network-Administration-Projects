# Network Administration Projects

A collection of hands-on networking and system administration exercises completed as part of my DevOps learning journey.

This repository focuses on practical Linux networking, network troubleshooting, traffic analysis, firewall configuration, DNS, and network performance testing.

## Scenarios

### Scenario 1: Web Server Setup
- Inspecting network interfaces and IP configuration.
- Identifying the default gateway and DNS servers.
- Configuring static IP addresses using Netplan.
- Testing network connectivity and DNS resolution.
- Inspecting listening ports and established connections.

### Scenario 2: Network Troubleshooting
- Capturing HTTP and DNS traffic using `tcpdump`.
- Analyzing PCAP files with Wireshark.
- Identifying TCP connections and DNS queries.
- Investigating TCP retransmissions and packet loss.
- Measuring TCP Round-Trip Time (RTT).
- Testing port connectivity using Telnet and Netcat.
- Troubleshooting network issues using the OSI model.

### Scenario 3: Network Security
- Configuring firewall rules using UFW and iptables.
- Managing inbound and outbound traffic.
- Monitoring network connections.
- Inspecting failed SSH login attempts.
- Identifying suspicious connections and unusual ports.

### Scenario 4: DNS & Routing
- Configuring local DNS resolution using `/etc/hosts`.
- Configuring DNS servers.
- Testing hostname resolution.
- Inspecting routing tables.
- Tracing network routes using `traceroute`.
- Designing and documenting network topology.

### Scenario 5: Protocols & Performance (Bonus)
- Comparing TCP and UDP protocols.
- Understanding protocol use cases.
- Inspecting active TCP and UDP connections.
- Measuring bandwidth, latency, jitter, and packet loss using `iperf3`.

## Tools & Technologies

| Category | Tools |
|---|---|
| Operating System | Linux, Ubuntu, WSL |
| Scripting | Bash |
| Network Analysis | Wireshark, tshark, tcpdump |
| Network Utilities | ping, ss, netstat, traceroute |
| Network Security | UFW, iptables |
| DNS | nslookup, dig, systemd-resolved |
| Performance Testing | iperf3 |
| Version Control | Git, GitHub |

## Project Structure

```text
Network-Administration-Projects/
│
├── HaniehVaziri_network_01/
│   ├── scenario_1/
│   ├── scenario_2/
│   ├── scenario_3/
│   ├── scenario_4/
│   └── scenario_5/
│
└── README.md
```

## Learning Objectives

- Develop practical Linux networking skills.
- Understand network configuration and troubleshooting.
- Analyze network traffic and TCP/IP behavior.
- Apply basic firewall and network security configurations.
- Understand DNS resolution and IP routing.
- Practice network performance monitoring.

## Author

**Hanieh Vaziri**

GitHub: [@haniehvzr](https://github.com/haniehvzr)

---

*This repository is part of my ongoing journey toward becoming a DevOps Engineer.*
