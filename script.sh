#!/usr/bin/env bash

#Проверяю что передан аргумент
if [ -z "$1"  ]; then
    echo "Argument not found" >&2
    exit 1
fi

#передаю переменные (время для лога, файл ошибок curl).
ts=$(date '+%Y-%m-%d %H:%M:%S')
errfile=$(mktemp /tmp/pulsekeeper-curl.XXXXXX) || {
   echo "Failed to create temporary file" >&2
   exit 1
}
trap 'rm -f -- "$errfile"' EXIT

# результата команды curl передаёт на read два значения (код ответа и время ответа)
read code time <<< "$(curl -sS -o /dev/null --max-time 30  -w '%{http_code} %{time_total}' "$1" 2>"$errfile")"

# Проверяется errfile (были ли ошибки curl). Если да, то их необходимо забрать и записать в основной лог keeper.log
if [ -s "$errfile" ]; then
   while IFS= read -r line; do
   echo "$ts ERROR $line" >> /var/log/pulsekeeper/keeper.log
   done < "$errfile"
fi

# блок записи в лог при успешных и ошибочных запросах
if [[ "$code" == 2* ]] || [[ "$code" == 3* ]]; then
   echo "$ts OK $time" | tee /var/www/html/pulsekeeper/index.html | tee -a /var/log/pulsekeeper/keeper.log
   exit 0
else
   echo "$ts FAIL $time" | tee /var/www/html/pulsekeeper/index.html | tee -a /var/log/pulsekeeper/keeper.log 1>&2
   exit 1
fi
