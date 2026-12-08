#!/usr/bin/env bash
if [ -z "$1"  ]; then
    echo "Argument not found" >&2
    exit 1
fi
ts=$(date '+%Y-%m-%d %H:%M:%S')
read code time <<< "$(curl -sS -o /dev/null --max-time 30  -w '%{http_code} %{time_total}' "$1")"
if [[ "$code" == 2* ]] || [[ "$code" == 3* ]]; then
   echo "$ts OK $time" >> /var/log/pulsekeeper/keeper.log
   exit 0
else
   echo "$ts FAIL $time" >> /var/log/pulsekeeper/keeper.log
   exit 1
fi
