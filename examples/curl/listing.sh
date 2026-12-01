#!/usr/bin/env bash
# Get listing details with the ScrapeBadger Airbnb Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/listing.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-listing

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/airbnb/listings/20669368" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
