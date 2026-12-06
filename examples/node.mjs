// UK Contracts Finder - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// SME suitable tenders in the last 14 days
const run = await client.actor('Turboextract/uk-contracts-finder').call({
    "publishedWithinDays": 14,
    "noticeTypes": [
        "tender"
    ],
    "smeSuitableOnly": true,
    "maxResults": 100
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.buyer, item.title, item.value);
}
