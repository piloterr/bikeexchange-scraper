<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bikeexchange-scraper"><img src="images/banner.png" alt="BikeExchange Scraper API by Piloterr – scrape BikeExchange data as JSON" width="100%"></a>
</p>

# BikeExchange Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr BikeExchange Scraper API** lets you extract public data from BikeExchange as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **BikeExchange Ad API** — Read one BikeExchange product page from its URL: title, brand, model year, lowest price, description and photos.
- **BikeExchange Search API** — Search bikes and e-bikes on BikeExchange by keyword or listing URL and get name, brand, model year, price in US dollars, image and product link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [BikeExchange Ad API](#bikeexchange-ad-api) | `/v2/bikeexchange/ad` | 100 | Read one BikeExchange product page from its URL |
| [BikeExchange Search API](#bikeexchange-search-api) | `/v2/bikeexchange/search` | 100 | Search bikes and e-bikes on BikeExchange by keyword or listing URL and get name, brand, model year, price in US dollars, image and product link. |

## Table of contents

- [How it works](#how-it-works)
- [BikeExchange Ad API](#bikeexchange-ad-api)
- [BikeExchange Search API](#bikeexchange-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## BikeExchange Ad API

Read one BikeExchange product page from its URL: title, brand, model year, lowest price, description and photos.

`GET | POST https://api.piloterr.com/v2/bikeexchange/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The URL of one BikeExchange product page (it contains /products/), up to 500 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bikeexchange/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.bikeexchange.com/en-US/products/trek_farley_9_winter_edition_2023",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BikeexchangeAd = {
  id?: string;
  url?: string;
  name?: string;
  year?: number;
  brand?: string;
  image?: string;
  price?: number;
  images?: string[];
  currency?: string;
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.bikeexchange.com/en-US/products/trek_farley_9_winter_edition_2023",
});

const response = await fetch(`https://api.piloterr.com/v2/bikeexchange/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BikeexchangeAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bikeexchange/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.bikeexchange.com/en-US/products/trek_farley_9_winter_edition_2023"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "trek_farley_9_winter_edition_2023",
  "url": "https://www.bikeexchange.com/en-US/products/trek_farley_9_winter_edition_2023",
  "name": "Farley 9 Winter Edition 2023",
  "year": 2023,
  "brand": "Trek",
  "image": "https://images.cdn.europe-west1.gcp.commercetools.com/078b97e9-ed31-4c81-baae-cdd44f3bf3c1/c518b8d44e8ce854d1c2-dewjyYdT.jpg",
  "price": 2299.92,
  "images": [
    "https://images.cdn.europe-west1.gcp.commercetools.com/078b97e9-ed31-4c81-baae-cdd44f3bf3c1/c518b8d44e8ce854d1c2-dewjyYdT.jpg"
  ],
  "currency": "USD",
  "description": "Trek Farley 9 Winter Edition 2023 now for sale online ✓ Get it from a local dealer ✓ Wide selection of offers ☆ More than 200 brands",
  "price_display": "$2,299.92"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Product identifier taken from the URL. |
| `url` | string | Product page URL. |
| `name` | string | Product title. |
| `year` | integer | Model year read from the title or URL, or null. |
| `brand` | string | Brand name. |
| `image` | string | First photo URL. |
| `price` | number | Lowest offered price. |
| `images` | string[] | Photo URLs. |
| `currency` | string | Currency code of the price. |
| `description` | string | Short page description. |
| `price_display` | string | Price formatted as text. |

## BikeExchange Search API

Search bikes and e-bikes on BikeExchange by keyword or listing URL and get name, brand, model year, price in US dollars, image and product link.

`GET | POST https://api.piloterr.com/v2/bikeexchange/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Search words, or the URL of a BikeExchange listing page on bikeexchange.com (a product URL is refused). 500 characters at most. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/bikeexchange/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "trek",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BikeexchangeSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    brand?: string;
    image?: string;
    price?: number;
    currency?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "trek",
});

const response = await fetch(`https://api.piloterr.com/v2/bikeexchange/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BikeexchangeSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/bikeexchange/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "trek"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "trek_allantplus_7s_stagger_gen_2_2025",
      "url": "https://www.bikeexchange.com/en-US/products/trek_allantplus_7s_stagger_gen_2_2025",
      "name": "Allant+ 7S Stagger Gen 2",
      "year": 2025,
      "brand": "Trek",
      "image": "https://images.cdn.europe-west1.gcp.commercetools.com/078b97e9-ed31-4c81-baae-cdd44f3bf3c1/7f01679fec4197297a01-wPa6D2az-medium.png",
      "price": 2299.93,
      "currency": "USD",
      "price_display": "$2,299.93"
    },
    {
      "id": "cannondale_tesoro_neo_x_1_2023",
      "url": "https://www.bikeexchange.com/en-US/products/cannondale_tesoro_neo_x_1_2023",
      "name": "Tesoro Neo X 1",
      "year": 2023,
      "brand": "Cannondale",
      "image": "https://images.cdn.europe-west1.gcp.commercetools.com/078b97e9-ed31-4c81-baae-cdd44f3bf3c1/e50fc4edb16ca1bd8c1f-28Gs9VGf-medium.png",
      "price": 2999,
      "currency": "USD",
      "price_display": "$2,999.00"
    }
  ],
  "pagination": {
    "next": "https://www.bikeexchange.com/en-US/search?q=trek&p=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 28,
    "total_results": 666
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products of the page: id, name, url, price, price_display, currency, brand, year and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (products returned), total_results announced by the site, total_pages derived from it, and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — BikeExchange plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape BikeExchange?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/bikeexchange/ad` **100**, `/v2/bikeexchange/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper) for plans.

### What data does the BikeExchange API return?

Each endpoint returns structured JSON: **BikeExchange Ad** — `id`, `url`, `name`, `year`, `brand`, `image`; **BikeExchange Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].brand`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=bikeexchange-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bikeexchange-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=bikeexchange-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>BikeExchange is a trademark of its respective owner. This repository is not affiliated with or endorsed by BikeExchange. Examples are released under the MIT license.</sub>
