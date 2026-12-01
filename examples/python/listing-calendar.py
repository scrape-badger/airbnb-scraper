"""Get the availability calendar with the ScrapeBadger Airbnb Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/listing-calendar.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-calendar
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

room_id = "20669368"

response = requests.get(
    f"https://scrapebadger.com/v1/airbnb/listings/{room_id}/calendar",
    headers={"X-API-Key": API_KEY},
    params={
        "months": 3,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
