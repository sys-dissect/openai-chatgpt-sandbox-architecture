#!/usr/bin/env bash
# Inspect VSOCK registration and device visibility; does not connect to any CID.
set -u
printf '\n===== module =====\n'; grep -E '^(vsock|vmw_vsock|virtio_vsock)' /proc/modules 2>/dev/null || true
printf '\n===== sysfs class =====\n'
for p in /sys/class/vsock /sys/class/misc/vsock /sys/bus/virtio/devices; do
  [ -e "$p" ] || continue
  ls -la "$p" 2>/dev/null || true
done
printf '\n===== vsock device node =====\n'
ls -l /dev/vsock 2>&1 || true
printf '\n===== misc device registration =====\n'
grep -i vsock /proc/misc /proc/devices 2>/dev/null || true
printf '\n===== proc socket table =====\n'
cat /proc/net/vsock 2>&1 || true
printf '\n===== kernel config hints =====\n'
if [ -r /proc/config.gz ] && command -v zgrep >/dev/null 2>&1; then
  zgrep -E 'CONFIG_VSOCKETS|CONFIG_VIRTIO_VSOCKETS' /proc/config.gz || true
fi
