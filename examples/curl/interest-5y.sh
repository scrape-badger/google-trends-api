#!/usr/bin/env bash
# Get five years of interest worldwide with the ScrapeBadger Google Trends API.
# One term, no `geo` (worldwide) and a five-year range, which Google returns as weekly
# points.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/interest-5y.sh
# Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/interest

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/google/trends/interest" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=bitcoin' \
  --data-urlencode 'date=today 5-y'
