#!/bin/sh
set -e
mkdir -p /tmp/xray
UUID="${UUID:-$(cat /proc/sys/kernel/random/uuid)}"
PORT="${PORT:-8080}"
cat > /tmp/xray/config.json <<JSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "$UUID"}],
        "decryption": "none"
      },
      "streamSettings": {"network": "ws", "wsSettings": {"path": "/tk-rail"}}
    }
  ],
  "outbounds": [{"protocol": "freedom", "settings": {}}]
}
JSON
echo "xray starting on port $PORT"
exec /usr/local/bin/xray run -c /tmp/xray/config.json
