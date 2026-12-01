#!/usr/bin/env bash
# Compare interest over time with the ScrapeBadger Google Trends API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/interest.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/interest

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/trends/interest" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=chatgpt,gemini,claude' \
  --data-urlencode 'geo=US' \
  --data-urlencode 'date=today 12-m'
