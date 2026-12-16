#!/usr/bin/env bash
# Read-only runtime inventory. Does not dump process environments.
set -u
section(){ printf '\n===== %s =====\n' "$1"; }
section identity
id
uname -a
cat /etc/os-release 2>/dev/null || true
section namespaces
for n in cgroup ipc mnt net pid user uts; do
  printf '%-8s ' "$n"; readlink "/proc/self/ns/$n" 2>/dev/null || true
done
section capabilities_and_seccomp
awk '/^(Uid|Gid|CapInh|CapPrm|CapEff|CapBnd|NoNewPrivs|Seccomp|Seccomp_filters):/ {print}' /proc/self/status 2>/dev/null || true
section cgroups
cat /proc/self/cgroup 2>/dev/null || true
for f in /sys/fs/cgroup/cpu.max /sys/fs/cgroup/memory.max /sys/fs/cgroup/memory.current; do
  [ ! -r "$f" ] || { printf '%s: ' "$f"; cat "$f"; }
done
section selected_network_configuration
printf 'NETWORK='; printenv NETWORK 2>/dev/null || true
printf 'START_PROXY='; printenv START_PROXY 2>/dev/null || true
printf 'NEKO_PROXY_PORT='; printenv NEKO_PROXY_PORT 2>/dev/null || true
printf 'HTTP_PROXY configured: '; [ -n "${HTTP_PROXY:-}${http_proxy:-}" ] && echo yes || echo no
printf 'HTTPS_PROXY configured: '; [ -n "${HTTPS_PROXY:-}${https_proxy:-}" ] && echo yes || echo no
printf 'ALL_PROXY configured: '; [ -n "${ALL_PROXY:-}${all_proxy:-}" ] && echo yes || echo no
section resolver
cat /etc/resolv.conf 2>/dev/null || true
section interfaces_and_routes
ip -brief address 2>/dev/null || true
ip route 2>/dev/null || true
section selected_process_names
ps -eo pid,ppid,uid,comm,args 2>/dev/null | grep -Ei '[p]roxy|[t]unnel|[d]erp|[v]pn|[n]etwork|[s]upervisor|[j]upyter|[u]vicorn' || true
