#!/usr/bin/env bash
# Get the availability calendar with the ScrapeBadger Airbnb Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/listing-calendar.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-calendar

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/airbnb/listings/20669368/calendar" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'months=3'
