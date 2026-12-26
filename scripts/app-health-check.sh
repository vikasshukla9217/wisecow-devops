
#!/bin/bash

# Application Health Checker

APP_URL=${1:-https://localhost}
TIMEOUT=5

HTTP_STATUS=$(curl -k -s -o /dev/null \
    -w "%{http_code}" \
    --max-time "$TIMEOUT" \
    -H "Host: wisecow.local" \
    "$APP_URL")

echo "Checking Application: $APP_URL"

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: ${HTTP_STATUS:-000}"
fi


