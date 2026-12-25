#!/bin/sh
set -e
# Render injects PORT; UUID and WSPATH must be set in the service env (no defaults on purpose).
PORT="${PORT:-8080}"
if [ -z "$UUID" ]; then
  echo "ERROR: UUID env var is not set" >&2
  exit 1
fi
WSPATH="${WSPATH:-/ws}"
sed "s/__PORT__/${PORT}/g; s/__UUID__/${UUID}/g; s#__PATH__#${WSPATH}#g" \
  /usr/local/xray/config.template.json > /usr/local/xray/config.json
exec /usr/local/xray/xray run -config /usr/local/xray/config.json
