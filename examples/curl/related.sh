#!/usr/bin/env bash
# Get related searches with the ScrapeBadger Google Trends API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/related.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/related

curl -sS --max-time 180 -G "https://scrapebadger.com/v1/google/trends/related" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=pickleball'
