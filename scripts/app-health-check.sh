i
#!/bin/bash

# Application Health Checker

APP_URL=${1:-http://localhost:4499}
TIMEOUT=5

echo "Checking Application: $APP_URL"

HTTP_STATUS=$(curl -s -o /dev/null \
    -w "%{http_code}" \
    --max-time "$TIMEOUT" \
    "$APP_URL")

if [[ "$HTTP_STATUS" == "200" ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: ${HTTP_STATUS:-000}"
fi

