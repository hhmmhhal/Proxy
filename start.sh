#!/bin/sh
# SECRET لازم يكون متغير في Railway (Variables)
if [ -z "$SECRET" ]; then
  echo "ERROR: set SECRET variable"; sleep 30; exit 1
fi
# حلقة تعيد التشغيل تلقائيا اذا وقف البروكسي
while true; do
  echo "starting mtg..."
  mtg simple-run -n 8.8.8.8 0.0.0.0:3128 "$SECRET"
  echo "mtg stopped, restarting in 2s"
  sleep 2
done
