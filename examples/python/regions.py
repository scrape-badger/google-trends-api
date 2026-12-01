"""Get interest by region with the ScrapeBadger Google Trends API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/regions.py
Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/regions
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/google/trends/regions",
    headers={"X-API-Key": API_KEY},
    params={
        "q": "pickleball",
        "geo": "US",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
