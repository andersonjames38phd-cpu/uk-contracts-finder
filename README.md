# UK Contracts Finder: Public Sector Tenders and Award Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/uk-contracts-finder)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20notice-brightgreen)](#pricing)

**Export UK public sector notices from Contracts Finder with notice type, title, description, buyer, buyer city and postcode, category, CPV code, procurement method, value in GBP, SME and VCSE suitability, tender deadline, contract dates, winning supplier, Companies House number, supplier size and notice link.** Filter by date, notice type, keyword, buyer, CPV code, category, postcode, value or SME suitability. No API key.

Contracts Finder published 741 notices in the last week: 686 contract awards worth GBP 654 million and 44 open tenders. 320 of the awards went to small and medium businesses.

**Try it now →** [apify.com/Turboextract/uk-contracts-finder](https://apify.com/Turboextract/uk-contracts-finder)

---

## Why this exists

- Contracts Finder shows notices as search results, a page at a time.
- Its OCDS API returns deeply nested JSON with parties, awards and documents.
- Matching winners to Companies House numbers takes manual work.
- Sales teams and SMEs need UK tenders and awards in one clean sheet.

---

## Who this is for

- **B2B sales teams** selling to suppliers that just won public contracts
- **SMEs** finding tenders marked suitable for small businesses
- **Bid writers and consultants** tracking opportunities for clients
- **Competitive intelligence teams** watching who wins NHS, council and university work
- **Analysts** studying UK public spending

---

## What you get

```json
{
  "noticeId": "91c38677-5b67-463e-9de8-915fe82ef656",
  "noticeType": "award",
  "title": "Taxi and MPV (1-8 seats) - Taxi and MPV (1-8 seats)",
  "buyer": "East Sussex County Council",
  "buyerCity": "Lewes",
  "buyerPostcode": "BN7 1UE",
  "category": "services",
  "cpvCode": "60000000",
  "cpvDescription": "Transport services (excl. Waste transport)",
  "procurementMethod": "Restricted procedure (above threshold)",
  "value": 56990,
  "currency": "GBP",
  "contractStart": "2026-12-02",
  "contractEnd": "2029-07-31",
  "supplier": "DrivoX",
  "supplierCompanyNumber": "13868223",
  "supplierScale": "sme",
  "awardDate": "2026-12-01",
  "url": "https://www.contractsfinder.service.gov.uk/Notice/91c38677-5b67-463e-9de8-915fe82ef656",
  "companiesHouseUrl": "https://find-and-update.company-information.service.gov.uk/company/13868223"
}
```

The sample is shortened. Rows also include the description, buyer contact and phone, delivery postcode, SME and VCSE flags, tender deadline, every supplier on the award and the OCDS ID.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[Contracts Finder OCDS API] --> C[Day by day, newest first] --> D[Buyer and supplier fields] --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Published within days**, like 7.
3. Add **Notice types**, like `tender`, or **CPV codes**, like `72` for IT.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~uk-contracts-finder/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"publishedWithinDays": 7, "noticeTypes": ["award"], "minValue": 100000, "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/uk-contracts-finder").call(run_input={"noticeTypes": ["tender"], "smeSuitableOnly": True, "publishedWithinDays": 14})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["buyer"], row["title"], row["value"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `publishedWithinDays` | 7 | Notices published in the last N days |
| `noticeTypes` | – | tender, award or planning |
| `keywords` | – | Words in title, description, CPV or supplier |
| `buyers` | – | Part of the buyer name |
| `cpvCodes` | – | CPV code prefixes |
| `categories` | – | goods, services or works |
| `postcodes` | – | Buyer or delivery postcode prefixes |
| `minValue` | 0 | Skip smaller notices |
| `smeSuitableOnly` | false | Only SME suitable notices |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per notice delivered.** 1,000 notices cost $2.

| Option | 1,000 notices |
|---|---|
| **UK Contracts Finder** | **$2** |
| Paid UK tender alert services | $50 to $400 per month |
| Searching Contracts Finder by hand | hours every week |

---

## Common use cases

- **Sales leads**: suppliers that just won funded work, with Companies House numbers
- **Bid alerts**: new tenders in your CPV codes and region
- **SME pipeline**: tenders buyers marked as suitable for small businesses
- **Competitor tracking**: awards won by rivals and their values
- **Datasets**: UK procurement data for research or AI

---

## Tips for best results

- Schedule a weekly run with **Notice types** `award` to get fresh supplier leads.
- Use **Postcodes** like `M` or `LS` to stay local.
- Join on **supplierCompanyNumber** to enrich winners with Companies House data.

---

## Pairs well with

- [UK Public Tenders](https://apify.com/Turboextract/uk-public-tenders): Find a Tender notices above the threshold
- [UK New Companies](https://apify.com/Turboextract/uk-new-companies): new Companies House registrations
- [World Bank Procurement](https://apify.com/Turboextract/world-bank-procurement): global tenders and awards

---

## FAQ

**Do I need a key?** No. The actor uses the public Contracts Finder OCDS API.

**How is this different from Find a Tender?** Contracts Finder covers lower value contracts in England and awards of all sizes. Find a Tender covers high value notices. Use UK Public Tenders for those.

**How fresh is the data?** Live. Notices appear as buyers publish them.

**Are supplier emails included?** No. Emails are removed. Rows keep the Companies House number and address.

**Can I get older notices?** Yes. Set Published within days up to 365.

---

## SEO keywords

UK Contracts Finder scraper, Contracts Finder API export, UK government contracts, UK public sector tenders, UK contract awards data, NHS tenders, council tenders UK, UK public procurement leads

---

## Support

- Actor page: https://apify.com/Turboextract/uk-contracts-finder
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
