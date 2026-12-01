#!/usr/bin/env bash
# Find the Trends topic for a term with the ScrapeBadger Google Trends API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/topic-autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/trends/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=tesla'
