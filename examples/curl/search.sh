#!/usr/bin/env bash
# Search stays with the ScrapeBadger Airbnb Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/airbnb/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Paris, France' \
  --data-urlencode "check_in=$(date -u -d '+30 days' +%F 2>/dev/null || date -u -v+30d +%F)" \
  --data-urlencode "check_out=$(date -u -d '+33 days' +%F 2>/dev/null || date -u -v+33d +%F)" \
  --data-urlencode 'adults=2'
