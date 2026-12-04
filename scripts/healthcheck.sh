#!/bin/sh

set -eu

URL="${1:-http://localhost:8080}"

echo "======================================"
echo "       APPLICATION HEALTH CHECK"
echo "======================================"

echo "Target URL: $URL"

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is not installed."
    exit 2
fi

if HTTP_STATUS=$(curl -sS \
    --output /dev/null \
    --write-out '%{http_code}' \
    --connect-timeout 5 \
    --max-time 10 \
    "$URL" 2>/dev/null); then
    :
else
    echo "FAIL: Unable to connect to $URL"
    exit 2
fi

echo "HTTP Status: $HTTP_STATUS"

if [ "$HTTP_STATUS" = "200" ]; then
    echo "SUCCESS: Application is healthy."
    exit 0
else
    echo "FAIL: Expected HTTP 200, received $HTTP_STATUS."
    exit 1
fi
