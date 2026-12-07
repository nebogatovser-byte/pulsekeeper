#!/usr/bin/env bash
if [ -z "$1"  ]; then
    echo "Argument not found" >&2
    exit 1
fi
read code time <<< "$(curl -sS -o /dev/null -w '%{http_code} %{time_total}' "$1")"
if [[ "$code" == 2* ]] || [[ "$code" == 3* ]]; then
   echo "OK $time"
   exit 0
else
   echo "FAIL $time"
   exit 1
fi
