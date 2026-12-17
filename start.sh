#!/bin/sh
# Siteyi yerel olarak başlatır: sh start.sh   (port değiştirmek için: PORT=3000 sh start.sh)

cd "$(dirname "$0")" || exit 1

PORT="${PORT:-8000}"
PID_FILE=".server.pid"
LOG_FILE=".server.log"
URL="http://localhost:$PORT"

if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "Sunucu zaten çalışıyor (PID $(cat "$PID_FILE")): $URL"
  exit 0
fi
rm -f "$PID_FILE"

if lsof -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Hata: $PORT portu başka bir program tarafından kullanılıyor. Örnek: PORT=3000 sh start.sh"
  exit 1
fi

nohup python3 -m http.server "$PORT" --bind 127.0.0.1 >"$LOG_FILE" 2>&1 &
echo $! >"$PID_FILE"

sleep 1
if ! kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "Sunucu başlatılamadı. Log:"
  cat "$LOG_FILE"
  rm -f "$PID_FILE"
  exit 1
fi

echo "Site çalışıyor: $URL (PID $(cat "$PID_FILE"))"
echo "Kapatmak için: sh stop.sh"
open "$URL" 2>/dev/null || xdg-open "$URL" 2>/dev/null || true
