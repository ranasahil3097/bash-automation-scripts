#!/bin/bash

if [ -z "$1" ]; then
    echo "File not provided"
    echo "Usage : $0 <file>"
    exit 1
fi

if [ ! -f $1 ]; then
   echo "Error : File $1 not found"
   exit 2
fi

Site_file="$1"

check_site() {
     local url="$1"
     curl -o /dev/null -s -w "%{http_code}" --max-time 5 "https://$url"
}

UP=0
REDIRECT=0
CLIENT_ERR=0
SERVER_ERR=0
UNREACHABLE=0

while read -r site; do
      [ -z "$site" ] && continue
      STATUS=$(check_site "$site")

    if [[ "$STATUS" =~ ^2 ]]; then
        echo "[UP]          $site -> $STATUS"
        UP=$((UP + 1))
    elif [[ "$STATUS" =~ ^3 ]]; then
        echo "[REDIRECT]    $site -> $STATUS"
        REDIRECT=$((REDIRECT + 1))
    elif [[ "$STATUS" =~ ^4 ]]; then
        echo "[CLIENT_ERR]  $site -> $STATUS"
        CLIENT_ERR=$((CLIENT_ERR + 1))
    elif [[ "$STATUS" =~ ^5 ]]; then
        echo "[SERVER_ERR]  $site -> $STATUS"
        SERVER_ERR=$((SERVER_ERR + 1))
    else
        echo "[UNREACHABLE] $site -> $STATUS"
        UNREACHABLE=$((UNREACHABLE + 1))
    fi
done < "$Site_file" 

echo ""
echo "===== Summary ====="
echo "UP:           $UP"
echo "REDIRECT:     $REDIRECT"
echo "CLIENT ERROR: $CLIENT_ERR"
echo "SERVER ERROR: $SERVER_ERR"
echo "UNREACHABLE:  $UNREACHABLE"

if [ "$CLIENT_ERR" -gt 0 ] || [ "$SERVER_ERR" -gt 0 ] || [ "$UNREACHABLE" -gt 0 ]; then
    exit 3
fi

exit 0
