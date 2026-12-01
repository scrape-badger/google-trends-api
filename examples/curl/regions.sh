#!/usr/bin/env bash
# Get interest by region with the ScrapeBadger Google Trends API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/regions.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/regions

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/trends/regions" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=pickleball' \
  --data-urlencode 'geo=US'
