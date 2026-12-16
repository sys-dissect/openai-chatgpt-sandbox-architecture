#!/usr/bin/env bash
# Read-only interface, route, listener and socket-counter inventory.
set -u
printf '\n===== addresses =====\n'; ip -details address 2>/dev/null || ip address 2>/dev/null || true
printf '\n===== routes =====\n'; ip route show table all 2>/dev/null || true
printf '\n===== neighbours =====\n'; ip neigh 2>/dev/null || true
printf '\n===== TCP listeners =====\n'; ss -ltnp 2>/dev/null || cat /proc/net/tcp /proc/net/tcp6 2>/dev/null || true
printf '\n===== UDP sockets =====\n'; ss -aunp 2>/dev/null || cat /proc/net/udp /proc/net/udp6 2>/dev/null || true
printf '\n===== network counters =====\n'; cat /proc/net/snmp /proc/net/netstat 2>/dev/null || true
printf '\n===== forwarding sysctl =====\n'; cat /proc/sys/net/ipv4/ip_forward 2>/dev/null || true
