#!/usr/bin/env bash
set -euo pipefail

APP_HOME="$(cd "$(dirname "$0")" && pwd)"
PID_FILE="${APP_HOME}/sentinel-dashboard.pid"

if [[ ! -f "${PID_FILE}" ]]; then
  echo "sentinel-dashboard is not running: pid file not found"
  exit 0
fi

PID="$(cat "${PID_FILE}")"
if ! kill -0 "${PID}" >/dev/null 2>&1; then
  rm -f "${PID_FILE}"
  echo "sentinel-dashboard is not running: stale pid removed"
  exit 0
fi

kill "${PID}"
for _ in {1..30}; do
  if ! kill -0 "${PID}" >/dev/null 2>&1; then
    rm -f "${PID_FILE}"
    echo "sentinel-dashboard stopped"
    exit 0
  fi
  sleep 1
done

echo "sentinel-dashboard did not stop in 30s, killing pid=${PID}"
kill -9 "${PID}"
rm -f "${PID_FILE}"
