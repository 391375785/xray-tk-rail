#!/bin/sh
set -e
mkdir -p /etc/xray
UUID="${UUID:-$(cat /proc/sys/kernel/random/uuid)}"
cat > /etc/xray/config.json <<JSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": 8080,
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
exec /usr/local/bin/xray run -c /etc/xray/config.json
