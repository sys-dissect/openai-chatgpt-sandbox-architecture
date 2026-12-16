#!/usr/bin/env bash
# Tests only the two public Python package endpoints used in the investigation.
# Does not alter proxy configuration or install packages.
set -u
for url in https://pypi.org/simple/ https://files.pythonhosted.org/; do
  printf '\n===== %s =====\n' "$url"
  if command -v curl >/dev/null 2>&1; then
    curl -sSI --max-time 10 "$url" 2>&1 | head -8 || true
  else
    echo 'curl unavailable'
  fi
done
if command -v pip >/dev/null 2>&1; then
  printf '\n===== pip download test (six; no dependencies) =====\n'
  mkdir -p /tmp/chatgpt-exec-env-piptest
  pip download --no-deps -d /tmp/chatgpt-exec-env-piptest six 2>&1 | tail -12 || true
else
  echo 'pip unavailable; skipped download test'
fi
