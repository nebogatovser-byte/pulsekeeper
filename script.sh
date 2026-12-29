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

# Выполняю HTTP-запрос и сохраняю его вывод в curl_output
curl_output=$(curl -sS -o /dev/null --max-time 30 -w '%{http_code} %{time_total}' "$1" 2>"$errfile")
# Сохраняю код завершения curl в curl_status
curl_status=$?
# Разбираю вывод curl: HTTP-код ответа и время выполнения
read -r code time <<< "$curl_output"

# Проверяется errfile (были ли ошибки curl). Если да, то их необходимо забрать и записать в основной лог keeper.log
if [ -s "$errfile" ]; then
   while IFS= read -r line; do
   echo "$ts ERROR $line" >> /var/log/pulsekeeper/keeper.log
   done < "$errfile"
fi

# блок записи в лог при успешных и ошибочных запросах
if [[ "$curl_status" -eq 0 ]] && { [[ "$code" == 2* ]] || [[ "$code" == 3* ]] }; then
   echo "$ts OK $time" | tee /var/www/html/pulsekeeper/index.html | tee -a /var/log/pulsekeeper/keeper.log
   exit 0
else
   echo "$ts FAIL $time" | tee /var/www/html/pulsekeeper/index.html | tee -a /var/log/pulsekeeper/keeper.log 1>&2
   exit 1
fi
