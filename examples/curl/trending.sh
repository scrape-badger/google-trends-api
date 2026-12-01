#!/usr/bin/env bash
# Get trending searches with the ScrapeBadger Google Trends API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/trending.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/trending

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/trends/trending" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'geo=US'
