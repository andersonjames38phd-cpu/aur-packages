#!/usr/bin/env bash
# AUR Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~aur-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Most popular packages right now (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "sort": "popularity",
    "maxResults": 200
  }'

# 2. Exact packages (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageNames": [
      "yay",
      "google-chrome",
      "visual-studio-code-bin"
    ]
  }'

# 3. Newest AUR packages (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "sort": "newest",
    "maxResults": 100
  }'
