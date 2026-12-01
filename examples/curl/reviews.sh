#!/usr/bin/env bash
# Get listing reviews with the ScrapeBadger Airbnb Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/airbnb/listings/20669368/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10' \
  --data-urlencode 'sort=MOST_RECENT'
