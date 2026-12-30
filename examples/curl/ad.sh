#!/usr/bin/env bash
# BikeExchange Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/bikeexchange/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.bikeexchange.com/en-US/products/trek_farley_9_winter_edition_2023
