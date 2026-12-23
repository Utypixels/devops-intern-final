
#!/usr/bin/env bash

set -euo pipefail

URL="${1:-http://127.0.0.1:8080/healthz}"

echo "Checking application health at: $URL"

if curl --fail --silent --show-error "$URL" > /dev/null; then
    echo "HEALTH CHECK PASSED: Application is responding."
    exit 0
else
    echo "HEALTH CHECK FAILED: Application is unavailable."
    exit 1
fi
