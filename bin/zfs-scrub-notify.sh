#!/usr/bin/env sh
set -eu
sock="${1:-/run/zfs-scrub.sock}"
now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
status="$(nc -U "$sock" </dev/null || true)"
if [ "$status" != "ONLINE" ]; then
  printf '%s pool_status=%s\n' "$now" "${status:-UNKNOWN}" >&2
  exit 1
fi