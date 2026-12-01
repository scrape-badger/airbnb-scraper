"""Get Experience details with the ScrapeBadger Airbnb Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/experience.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-experience
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

experience_id = "6960137"

response = requests.get(
    f"https://scrapebadger.com/v1/airbnb/experiences/{experience_id}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
