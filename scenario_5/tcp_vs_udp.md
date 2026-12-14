

# TCP vs UDP

## 1. Main Differences Between TCP and UDP

| Feature | TCP | UDP |
|---|---|---|
| Connection | Connection-oriented | Connectionless |
| Reliability | Reliable | Unreliable |
| Data Delivery | Guarantees delivery | Does not guarantee delivery |
| Packet Order | Maintains packet order | Does not guarantee packet order |
| Speed | Generally has more overhead | Generally has less overhead |
| Error Handling | Error detection and retransmission | Error detection, but no retransmission by default |
| Header Size | 20 bytes minimum | 8 bytes |
| Flow Control | Supported | Not supported by UDP itself |
| Congestion Control | Supported | Not provided by UDP itself |

## 2. Suitable Protocol for Each Service

### 2.1 Video Streaming

**Suitable Protocol: UDP**

UDP is suitable for real-time video streaming because low latency is important. Losing a few packets may reduce video quality, but waiting for retransmission can cause buffering and delays.

Note: Many modern streaming services also use TCP or QUIC over UDP.

### 2.2 File Transfer (FTP)

**Suitable Protocol: TCP**

FTP uses TCP because files must arrive completely and without corruption. TCP provides reliable delivery and maintains the correct packet order.

### 2.3 DNS Query

**Suitable Protocol: UDP**

DNS usually uses UDP because queries are small and require low overhead and fast responses. TCP is also used for large responses and DNS zone transfers.

### 2.4 Web Browsing (HTTP/HTTPS)

**Suitable Protocol: TCP**

Traditional HTTP/1.1 and HTTP/2 over HTTPS use TCP because reliable and ordered data delivery is important.

Note: HTTP/3 uses QUIC over UDP.

### 2.5 VoIP Call

**Suitable Protocol: UDP**

UDP is suitable for VoIP because low latency is more important than retransmitting every lost packet. A small amount of packet loss is usually preferable to delayed audio.

### 2.6 Database Query

**Suitable Protocol: TCP**

TCP is generally used for database connections because queries and results must be delivered reliably and in the correct order.

## 3. Checking TCP and UDP Connections

The `netstat` command can be used to display TCP and UDP sockets on the system.

### 3.1 Display Listening TCP and UDP Sockets

Command:

```bash
netstat -tuln
```

Options:

- `-t`: Display TCP sockets.
- `-u`: Display UDP sockets.
- `-l`: Display listening sockets.
- `-n`: Display numerical addresses and port numbers.

Output:

```text
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State
tcp        0      0 10.255.255.254:53       0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.1:59539         0.0.0.0:*               LISTEN
tcp        0      0 0.0.0.0:80              0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.1:38089         0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.1:45181         0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.54:53           0.0.0.0:*               LISTEN
tcp        0      0 127.0.0.53:53           0.0.0.0:*               LISTEN
tcp6       0      0 :::80                   :::*                    LISTEN
udp        0      0 127.0.0.54:53           0.0.0.0:*
udp        0      0 127.0.0.53:53           0.0.0.0:*
udp        0      0 10.255.255.254:53       0.0.0.0:*
udp        0      0 127.0.0.1:323           0.0.0.0:*
udp6       0      0 ::1:323                 :::*
```

### 3.2 Display TCP and UDP Sockets Including Active Connections

Command:

```bash
netstat -tun
```

Options:

- `-t`: Display TCP sockets.
- `-u`: Display UDP sockets.
- `-n`: Display numerical addresses and port numbers.

Output:

```text
Active Internet connections (w/o servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State
tcp        0      0 172.22.166.88:56518     140.82.121.6:443        ESTABLISHED
tcp        0      0 172.22.166.88:56528     140.82.121.6:443        ESTABLISHED
tcp        0      0 172.22.166.88:56534     140.82.121.6:443        ESTABLISHED
tcp        0      0 172.22.166.88:55918     13.107.5.93:443         TIME_WAIT
tcp        0      0 172.22.166.88:51670     150.171.109.162:443     TIME_WAIT
tcp        0      0 127.0.0.1:59539         127.0.0.1:41062         ESTABLISHED
tcp        0      0 172.22.166.88:49680     4.150.223.112:443       TIME_WAIT
tcp        0      0 172.22.166.88:49848     4.150.223.112:443       TIME_WAIT
tcp        0      0 172.22.166.88:49856     4.150.223.112:443       TIME_WAIT
tcp        0      0 127.0.0.1:41062         127.0.0.1:59539         ESTABLISHED
tcp        0      0 127.0.0.1:45181         127.0.0.1:48696         ESTABLISHED
tcp        0      0 127.0.0.1:45181         127.0.0.1:48702         ESTABLISHED
tcp        0      0 127.0.0.1:48696         127.0.0.1:45181         ESTABLISHED
tcp        0      0 127.0.0.1:48702         127.0.0.1:45181         ESTABLISHED
```

## 4. Analysis of Actual System Output

Based on the `netstat` results:

1. **TCP:** The system has several TCP sockets in the LISTEN state.
2. **Established Connections:** Several TCP connections are currently in the ESTABLISHED state.
3. **TIME_WAIT:** Some TCP connections are in the TIME_WAIT state, meaning they have been closed but are temporarily retained in the TCP connection state table.
4. **HTTPS:** TCP port 443 appears in several connections, indicating communication with HTTPS services.
5. **HTTP:** TCP port 80 appears in the LISTEN state, indicating that a service is listening on this port.
6. **UDP:** Several UDP sockets are present on port 53, which is commonly used for DNS communication.
7. **Local Connections:** Some TCP connections use the loopback address `127.0.0.1`, indicating communication between local processes.

**Result:** Both TCP and UDP protocols are present on the system. TCP is used for established connections and listening services, while UDP sockets are also active, including DNS-related sockets.

## 5. Conclusion

TCP provides reliable and ordered data transmission, making it suitable for file transfers, traditional web browsing, and database connections.

UDP provides low-overhead communication with lower latency, making it suitable for real-time applications such as VoIP and many streaming and DNS queries.

Both protocols are important in computer networks, and each is selected based on the requirements of the application.

