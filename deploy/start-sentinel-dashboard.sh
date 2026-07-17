#!/usr/bin/env bash
set -euo pipefail

APP_NAME="sentinel-dashboard"
APP_HOME="$(cd "$(dirname "$0")" && pwd)"
JAR_FILE="${APP_HOME}/sentinel-dashboard.jar"
ENV_FILE="${APP_HOME}/sentinel-dashboard.env"
PID_FILE="${APP_HOME}/${APP_NAME}.pid"
LOG_DIR="${APP_HOME}/logs"
LOG_FILE="${LOG_DIR}/${APP_NAME}.log"

if [[ ! -f "${JAR_FILE}" ]]; then
  echo "Missing jar: ${JAR_FILE}"
  exit 1
fi

if [[ -f "${PID_FILE}" ]] && kill -0 "$(cat "${PID_FILE}")" >/dev/null 2>&1; then
  echo "${APP_NAME} is already running, pid=$(cat "${PID_FILE}")"
  exit 0
fi

if [[ -f "${ENV_FILE}" ]]; then
  set -a
  # shellcheck disable=SC1090
  source "${ENV_FILE}"
  set +a
fi

SERVER_PORT="${SERVER_PORT:-8858}"
SERVER_ADDRESS="${SERVER_ADDRESS:-127.0.0.1}"
SERVER_FORWARD_HEADERS_STRATEGY="${SERVER_FORWARD_HEADERS_STRATEGY:-framework}"
JAVA_OPTS="${JAVA_OPTS:-"-Xms256m -Xmx512m"}"
SENTINEL_AUTH_USERNAME="${SENTINEL_AUTH_USERNAME:-sentinel}"
SENTINEL_AUTH_PASSWORD="${SENTINEL_AUTH_PASSWORD:-sentinel}"
NACOS_ADDR="${NACOS_ADDR:-127.0.0.1:8848}"
NACOS_NAMESPACE="${NACOS_NAMESPACE:-}"
NACOS_USERNAME="${NACOS_USERNAME:-}"
NACOS_PASSWORD="${NACOS_PASSWORD:-}"
mkdir -p "${LOG_DIR}"

nohup java ${JAVA_OPTS} -jar "${JAR_FILE}" \
  --server.port="${SERVER_PORT}" \
  --server.address="${SERVER_ADDRESS}" \
  --server.forward-headers-strategy="${SERVER_FORWARD_HEADERS_STRATEGY}" \
  --auth.username="${SENTINEL_AUTH_USERNAME}" \
  --auth.password="${SENTINEL_AUTH_PASSWORD}" \
  --nacos.addr="${NACOS_ADDR}" \
  --nacos.namespace="${NACOS_NAMESPACE}" \
  --nacos.username="${NACOS_USERNAME}" \
  --nacos.password="${NACOS_PASSWORD}" \
  > "${LOG_FILE}" 2>&1 &

echo $! > "${PID_FILE}"
echo "${APP_NAME} started, pid=$(cat "${PID_FILE}"), address=${SERVER_ADDRESS}, port=${SERVER_PORT}"
echo "Log: ${LOG_FILE}"
