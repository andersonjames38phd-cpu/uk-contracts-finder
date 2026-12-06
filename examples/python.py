"""UK Contracts Finder - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Contract awards over GBP 100,000 in the last 7 days
run = client.actor("Turboextract/uk-contracts-finder").call(run_input={
    "publishedWithinDays": 7,
    "noticeTypes": [
        "award"
    ],
    "minValue": 100000,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("buyer"), item.get("title"), item.get("value"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
