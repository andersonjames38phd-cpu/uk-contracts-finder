#!/usr/bin/env bash
# UK Contracts Finder - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~uk-contracts-finder"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Contract awards over GBP 100,000 in the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 7,
    "noticeTypes": [
      "award"
    ],
    "minValue": 100000,
    "maxResults": 200
  }'

# 2. SME suitable tenders in the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 14,
    "noticeTypes": [
      "tender"
    ],
    "smeSuitableOnly": true,
    "maxResults": 100
  }'

# 3. IT services notices from NHS buyers (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 30,
    "cpvCodes": [
      "72"
    ],
    "buyers": [
      "NHS"
    ],
    "maxResults": 200
  }'
