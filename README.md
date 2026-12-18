<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="GOAT Scraper API by Piloterr – scrape GOAT data as JSON" width="100%"></a>
</p>

# GOAT Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr GOAT Scraper API** lets you extract public data from GOAT as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **GOAT Prices API** — Read GOAT size prices for US, France, or the UK.
- **GOAT Product API** — GOAT product API: read a GOAT sneaker or apparel page by slug or URL, with name, brand, SKU, price, last sold price and sizes.
- **GOAT Search API** — GOAT search API: search GOAT by keyword and get the matching product suggestions from the GOAT search.
- **GOAT Trends API** — GOAT trends API: list trending GOAT products, 24 per page, sorted by popular, relevance, recent or release date.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [GOAT Prices API](#goat-prices-api) | `/v2/goat/prices` | 100 | Read GOAT size prices for US, France, or the UK. |
| [GOAT Product API](#goat-product-api) | `/v2/goat/product` | 100 | GOAT product API |
| [GOAT Search API](#goat-search-api) | `/v2/goat/search` | 100 | GOAT search API |
| [GOAT Trends API](#goat-trends-api) | `/v2/goat/trends` | 100 | GOAT trends API |

## Table of contents

- [How it works](#how-it-works)
- [GOAT Prices API](#goat-prices-api)
- [GOAT Product API](#goat-product-api)
- [GOAT Search API](#goat-search-api)
- [GOAT Trends API](#goat-trends-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## GOAT Prices API

Read GOAT size prices for US, France, or the UK.

`GET | POST https://api.piloterr.com/v2/goat/prices` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Numeric GOAT product id, a slug, or a goat.com product URL. |
| `country` | string | — | US, FR, or GB. GOAT still returns USD; the amount changes with the country. |
| `return_page_source` | boolean | — | Return the buy-bar JSON instead of the parsed sizes. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/goat/prices",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "1403298",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GoatPrices = {
  id?: string;
  country?: string;
  currency?: string;
  variants?: {
    size?: string;
    price?: number;
    currency?: string;
    stock_status?: string;
    price_display?: string;
    shoe_condition?: string;
  }[];
};

const params = new URLSearchParams({
  "query": "1403298",
});

const response = await fetch(`https://api.piloterr.com/v2/goat/prices?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GoatPrices;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/goat/prices
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "1403298"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1403298",
  "country": "US",
  "currency": "USD",
  "variants": [
    {
      "size": "10",
      "price": 524,
      "currency": "USD",
      "stock_status": "in_stock",
      "price_display": "$524.00",
      "shoe_condition": "new_no_defects"
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `country` | string |  |
| `currency` | string |  |
| `variants[]` | object[] |  |
| `variants[].size` | string |  |
| `variants[].price` | integer |  |
| `variants[].currency` | string |  |
| `variants[].stock_status` | string |  |
| `variants[].price_display` | string |  |
| `variants[].shoe_condition` | string |  |

## GOAT Product API

GOAT product API: read a GOAT sneaker or apparel page by slug or URL, with name, brand, SKU, price, last sold price and sizes.

`GET | POST https://api.piloterr.com/v2/goat/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | GOAT slug, or a goat.com product URL. The locale is the first path segment, for example /en-us/ or /fr-fr/. |
| `return_page_source` | boolean | — | Return the Next.js product JSON instead of the parsed product. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/goat/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.goat.com/en-us/sneakers/air-jordan-1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GoatProduct = {
  id?: string;
  url?: string;
  name?: string;
  slug?: string;
  brand?: string;
  price?: number;
  category?: string;
  currency?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.goat.com/en-us/sneakers/air-jordan-1",
});

const response = await fetch(`https://api.piloterr.com/v2/goat/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GoatProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/goat/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.goat.com/en-us/sneakers/air-jordan-1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1403298",
  "url": "https://www.goat.com/en-us/sneakers/air-jordan-1",
  "name": "Air Jordan 1 Retro High OG",
  "slug": "air-jordan-1",
  "brand": "Air Jordan",
  "price": 524,
  "category": "sneakers",
  "currency": "USD",
  "price_display": "$524.00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `slug` | string |  |
| `brand` | string |  |
| `price` | integer |  |
| `category` | string |  |
| `currency` | string |  |
| `price_display` | string |  |

## GOAT Search API

GOAT search API: search GOAT by keyword and get the matching product suggestions from the GOAT search.

`GET | POST https://api.piloterr.com/v2/goat/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Search text, for example jordan. |
| `return_page_source` | boolean | — | Return the suggestion JSON instead of the parsed cards. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/goat/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "jordan",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GoatSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    slug?: string;
    image?: string;
    category?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "jordan",
});

const response = await fetch(`https://api.piloterr.com/v2/goat/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GoatSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/goat/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "jordan"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1403298",
      "url": "https://www.goat.com/en-us/sneakers/air-jordan-1",
      "name": "Air Jordan 1",
      "slug": "air-jordan-1",
      "image": "https://image.goat.com/air-jordan.png",
      "category": "shoes"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 8,
    "total_pages": 1,
    "total_results": 8
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].image` | string |  |
| `results[].category` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## GOAT Trends API

GOAT trends API: list trending GOAT products, 24 per page, sorted by popular, relevance, recent or release date.

`GET | POST https://api.piloterr.com/v2/goat/trends` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `page` | number | — | Page number, starting at 1. Each page has 24 products. |
| `sort_by` | string | — | popular, relevance, recent, or release_date. recent and release_date keep footwear only. |
| `return_page_source` | boolean | — | Return the search JSON instead of the parsed cards. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/goat/trends",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "page": "1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GoatTrends = {
  results?: {
    id?: string;
    name?: string;
    brand?: string;
    price?: number;
    currency?: string;
    in_stock?: boolean;
    release_date?: string;
    price_display?: string;
  }[];
  pagination?: {
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "page": "1",
});

const response = await fetch(`https://api.piloterr.com/v2/goat/trends?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GoatTrends;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/goat/trends
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"page": "1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1403298",
      "name": "Air Jordan 1",
      "brand": "Nike",
      "price": 524,
      "currency": "USD",
      "in_stock": true,
      "release_date": "2024-11-01",
      "price_display": "$524.00"
    }
  ],
  "pagination": {
    "page": 1,
    "per_page": 24,
    "total_pages": 10,
    "total_results": 240
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].name` | string |  |
| `results[].brand` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].release_date` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Prices | Product | Search | Trends |
|---|---|---|---|---|
| cURL (Bash) | [`prices`](examples/curl/prices.sh) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) | [`trends`](examples/curl/trends.sh) |
| PHP | [`prices`](examples/php/prices.php) | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) | [`trends`](examples/php/trends.php) |
| C# | [`prices`](examples/csharp/Prices.cs) | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) | [`trends`](examples/csharp/Trends.cs) |
| Go | [`prices`](examples/go/prices.go) | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) | [`trends`](examples/go/trends.go) |
| Java | [`prices`](examples/java/PricesExample.java) | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) | [`trends`](examples/java/TrendsExample.java) |
| Ruby | [`prices`](examples/ruby/prices.rb) | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) | [`trends`](examples/ruby/trends.rb) |
| Node.js | [`prices`](examples/nodejs/prices.mjs) | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) | [`trends`](examples/nodejs/trends.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — GOAT plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape GOAT?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/goat/prices` **100**, `/v2/goat/product` **100**, `/v2/goat/search` **100**, `/v2/goat/trends` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the GOAT API return?

Each endpoint returns structured JSON: **GOAT Prices** — `id`, `country`, `currency`, `variants[]`, `variants[].size`, `variants[].price`; **GOAT Product** — `id`, `url`, `name`, `slug`, `brand`, `price`; **GOAT Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].slug`, `results[].image`; **GOAT Trends** — `results[]`, `results[].id`, `results[].name`, `results[].brand`, `results[].price`, `results[].currency`.

### How do I paginate GOAT results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `country` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>GOAT is a trademark of its respective owner. This repository is not affiliated with or endorsed by GOAT. Examples are released under the MIT license.</sub>
