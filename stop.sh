#!/bin/sh
# start.sh ile başlatılan yerel sunucuyu kapatır: sh stop.sh

cd "$(dirname "$0")" || exit 1

PID_FILE=".server.pid"

if [ ! -f "$PID_FILE" ]; then
  echo "Çalışan bir sunucu bulunamadı."
  exit 0
fi

PID="$(cat "$PID_FILE")"
if kill -0 "$PID" 2>/dev/null; then
  kill "$PID"
  echo "Sunucu kapatıldı (PID $PID)."
else
  echo "Sunucu zaten kapalıydı."
fi
rm -f "$PID_FILE"
