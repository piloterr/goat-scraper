#!/usr/bin/env bash
# GOAT Prices API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./prices.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/goat/prices" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=1403298
