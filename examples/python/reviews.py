"""Get listing reviews with the ScrapeBadger Airbnb Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/reviews.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-reviews
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

room_id = "20669368"

response = requests.get(
    f"https://scrapebadger.com/v1/airbnb/listings/{room_id}/reviews",
    headers={"X-API-Key": API_KEY},
    params={
        "limit": 10,
        "sort": "MOST_RECENT",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
