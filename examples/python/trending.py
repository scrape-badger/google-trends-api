"""Get trending searches with the ScrapeBadger Google Trends API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/trending.py
Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/trending
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/google/trends/trending",
    headers={"X-API-Key": API_KEY},
    params={
        "geo": "US",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
