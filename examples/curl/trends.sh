#!/usr/bin/env bash
# GOAT Trends API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./trends.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/goat/trends" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode page=1
