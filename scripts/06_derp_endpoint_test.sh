#!/usr/bin/env bash
# Optional direct test of the user-supplied DERP hostname. Does not use a proxy.
# The IP is informational; DNS is tested first. No port scanning is performed.
set -u
HOST=oc1-aagaumulga.duckdns.org
printf 'Host: %s\n' "$HOST"
printf '\n===== resolver =====\n'
getent ahosts "$HOST" 2>&1 | head -10 || true
printf '\n===== HTTPS HEAD =====\n'
curl --noproxy '*' -sSI --connect-timeout 5 --max-time 10 "https://${HOST}/generate_204" 2>&1 | head -12 || true
