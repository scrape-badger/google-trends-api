"""Get five years of interest worldwide with the ScrapeBadger Google Trends API.

One term, no `geo` (worldwide) and a five-year range, which Google returns as weekly
points.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/interest-5y.py
Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/interest
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/google/trends/interest",
    headers={"X-API-Key": API_KEY},
    params={
        "q": "bitcoin",
        "date": "today 5-y",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
