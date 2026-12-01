#!/usr/bin/env bash
# Get Experience details with the ScrapeBadger Airbnb Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/experience.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/airbnb/get-experience

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/airbnb/experiences/6960137" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
