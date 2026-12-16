#!/usr/bin/env bash
# Enumerate socket paths and listening Unix sockets without connecting to them.
set -u
for d in /run /var/run /tmp; do
  [ -d "$d" ] || continue
  printf '\n===== Unix socket paths under %s (max depth 3) =====\n' "$d"
  find "$d" -maxdepth 3 -type s -printf '%m %u:%g %p\n' 2>/dev/null | sort || true
done
printf '\n===== ss -lxnp =====\n'
ss -lxnp 2>/dev/null || true
printf '\n===== /proc/net/unix =====\n'
cat /proc/net/unix 2>/dev/null || true
