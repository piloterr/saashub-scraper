<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="SaaSHub Scraper API by Piloterr – scrape SaaSHub data as JSON" width="100%"></a>
</p>

# SaaSHub Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr SaaSHub Scraper API** lets you extract public data from SaaSHub as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **SaaSHub Alternatives API** — List the alternatives SaaSHub shows for a product.
- **SaaSHub Product API** — Read one SaaSHub product, including its tagline, categories, features, and screenshots.
- **SaaSHub Search API** — Search SaaSHub software by keyword, slug, or product URL.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [SaaSHub Alternatives API](#saashub-alternatives-api) | `/v2/saashub/alternatives` | 100 | List the alternatives SaaSHub shows for a product. |
| [SaaSHub Product API](#saashub-product-api) | `/v2/saashub/product` | 100 | Read one SaaSHub product, including its tagline, categories, features, and screenshots. |
| [SaaSHub Search API](#saashub-search-api) | `/v2/saashub/search` | 100 | Search SaaSHub software by keyword, slug, or product URL. |

## Table of contents

- [How it works](#how-it-works)
- [SaaSHub Alternatives API](#saashub-alternatives-api)
- [SaaSHub Product API](#saashub-product-api)
- [SaaSHub Search API](#saashub-search-api)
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

## SaaSHub Alternatives API

List the alternatives SaaSHub shows for a product.

`GET | POST https://api.piloterr.com/v2/saashub/alternatives` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product slug or SaaSHub URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/saashub/alternatives",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://saashub.com/notion-alternatives",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SaashubAlternatives = {
  results?: {
    url?: string;
    logo?: string;
    name?: string;
    slug?: string;
    price?: number;
    pricing?: string;
    tagline?: string;
    website?: string;
    features?: string[];
    position?: number;
    verified?: boolean;
    sponsored?: boolean;
    compare_url?: string;
    price_display?: string;
    alternatives_url?: string;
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
  "query": "https://saashub.com/notion-alternatives",
});

const response = await fetch(`https://api.piloterr.com/v2/saashub/alternatives?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SaashubAlternatives;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/saashub/alternatives
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://saashub.com/notion-alternatives"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://saashub.com/asana",
      "logo": "https://cdn-b.saashub.com/images/app/service_logos/1/cab5d7b9e2b4/medium.png?1632899889",
      "name": "Asana",
      "slug": "asana",
      "price": 11.99,
      "pricing": "freemium",
      "tagline": "Asana project management is an effort to re-imagine how we work together, through modern productivity software. Fast and versatile, Asana…",
      "website": "https://asana.com/",
      "features": [
        "User-friendly Interface",
        "Collaboration Features"
      ],
      "position": 1,
      "verified": false,
      "sponsored": false,
      "compare_url": "https://saashub.com/compare-notion-vs-asana",
      "price_display": "$11.99 / Monthly (Per user - Premium)",
      "alternatives_url": "https://saashub.com/asana-alternatives"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 14,
    "total_pages": 1,
    "total_results": 14
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].price` | number |  |
| `results[].pricing` | string |  |
| `results[].tagline` | string |  |
| `results[].website` | string |  |
| `results[].features` | string[] |  |
| `results[].position` | integer |  |
| `results[].verified` | boolean |  |
| `results[].sponsored` | boolean |  |
| `results[].compare_url` | string |  |
| `results[].price_display` | string |  |
| `results[].alternatives_url` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## SaaSHub Product API

Read one SaaSHub product, including its tagline, categories, features, and screenshots.

`GET | POST https://api.piloterr.com/v2/saashub/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product slug or SaaSHub URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/saashub/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://saashub.com/notion",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SaashubProduct = {
  url?: string;
  logo?: string;
  name?: string;
  slug?: string;
  links?: {
    url?: string;
    label?: string;
  }[];
  status?: string;
  country?: string;
  tagline?: string;
  website?: string;
  features?: {
    name?: string;
    description?: string;
  }[];
  categories?: {
    url?: string;
    name?: string;
  }[];
  pricing_url?: string;
  screenshots?: {
    url?: string;
    title?: string;
    captured_at?: string;
  }[];
  review_count?: number;
  alternatives_url?: string;
  alternatives_count?: number;
};

const params = new URLSearchParams({
  "query": "https://saashub.com/notion",
});

const response = await fetch(`https://api.piloterr.com/v2/saashub/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SaashubProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/saashub/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://saashub.com/notion"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://saashub.com/notion",
  "logo": "https://cdn-b.saashub.com/images/app/service_logos/12/b065878f8d2c/large.png?1531643284",
  "name": "Notion",
  "slug": "notion",
  "links": [
    {
      "url": "https://www.notion.so/blog",
      "label": "Blog"
    },
    {
      "url": "https://vibevoted.com/notion",
      "label": "2 VibeVoted sessions"
    }
  ],
  "status": "UP",
  "country": "the United States",
  "tagline": "All-in-one workspace. One tool for your whole team. Write, plan, and get organized.",
  "website": "https://www.notion.com/",
  "features": [
    {
      "name": "All-in-One Workspace",
      "description": "Notion combines note-taking, task management, databases, calendars, and collaboration features in a single platform, reducing the need fo…"
    },
    {
      "name": "Highly Customizable",
      "description": "Users can tailor Notion to fit their specific workflow with customizable templates, pages, and databases, making it versatile for various…"
    }
  ],
  "categories": [
    {
      "url": "https://saashub.com/best-productivity-software",
      "name": "Productivity"
    },
    {
      "url": "https://saashub.com/best-work-collaboration-software",
      "name": "Work Collaboration"
    }
  ],
  "pricing_url": "https://www.notion.com/pricing",
  "screenshots": [
    {
      "url": "https://cdn-b.saashub.com/images/app/screenshots/8/bf8730c76384/landing-original.jpg?1694579561",
      "title": "Notion Landing page",
      "captured_at": "2023-09-12"
    }
  ],
  "review_count": 4,
  "alternatives_url": "https://saashub.com/notion-alternatives",
  "alternatives_count": 240
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `logo` | string |  |
| `name` | string |  |
| `slug` | string |  |
| `links[]` | object[] |  |
| `links[].url` | string |  |
| `links[].label` | string |  |
| `status` | string |  |
| `country` | string |  |
| `tagline` | string |  |
| `website` | string |  |
| `features[]` | object[] |  |
| `features[].name` | string |  |
| `features[].description` | string |  |
| `categories[]` | object[] |  |
| `categories[].url` | string |  |
| `categories[].name` | string |  |
| `pricing_url` | string |  |
| `screenshots[]` | object[] |  |
| `screenshots[].url` | string |  |
| `screenshots[].title` | string |  |
| `screenshots[].captured_at` | string |  |
| `review_count` | integer |  |
| `alternatives_url` | string |  |
| `alternatives_count` | integer |  |

## SaaSHub Search API

Search SaaSHub software by keyword, slug, or product URL.

`GET | POST https://api.piloterr.com/v2/saashub/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, product slug, or SaaSHub URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/saashub/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "notion",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SaashubSearch = {
  results?: {
    url?: string;
    logo?: string;
    name?: string;
    slug?: string;
    tagline?: string;
    website?: string;
    position?: number;
    verified?: boolean;
    sponsored?: boolean;
    alternatives_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "notion",
});

const response = await fetch(`https://api.piloterr.com/v2/saashub/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SaashubSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/saashub/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "notion"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://saashub.com/notion",
      "logo": "https://cdn-b.saashub.com/images/app/service_logos/12/b065878f8d2c/medium.png?1531643284",
      "name": "Notion",
      "slug": "notion",
      "tagline": "🇺🇸 All-in-one workspace. One tool for your whole team. Write, plan, and get organized.",
      "website": "https://www.notion.com/",
      "position": 1,
      "verified": false,
      "sponsored": false,
      "alternatives_url": "https://saashub.com/notion-alternatives"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": null,
    "total_results": 1000
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].tagline` | string |  |
| `results[].website` | string |  |
| `results[].position` | integer |  |
| `results[].verified` | boolean |  |
| `results[].sponsored` | boolean |  |
| `results[].alternatives_url` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Alternatives | Product | Search |
|---|---|---|---|
| cURL (Bash) | [`alternatives`](examples/curl/alternatives.sh) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`alternatives`](examples/php/alternatives.php) | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`alternatives`](examples/csharp/Alternatives.cs) | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`alternatives`](examples/go/alternatives.go) | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`alternatives`](examples/java/AlternativesExample.java) | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`alternatives`](examples/ruby/alternatives.rb) | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`alternatives`](examples/nodejs/alternatives.mjs) | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — SaaSHub plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape SaaSHub?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/saashub/alternatives` **100**, `/v2/saashub/product` **100**, `/v2/saashub/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the SaaSHub API return?

Each endpoint returns structured JSON: **SaaSHub Alternatives** — `results[]`, `results[].url`, `results[].logo`, `results[].name`, `results[].slug`, `results[].price`; **SaaSHub Product** — `url`, `logo`, `name`, `slug`, `links[]`, `links[].url`; **SaaSHub Search** — `results[]`, `results[].url`, `results[].logo`, `results[].name`, `results[].slug`, `results[].tagline`.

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

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Indie Hackers Scraper API](https://github.com/piloterr/indiehackers-scraper)
- [Launching Next Scraper API](https://github.com/piloterr/launchingnext-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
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

<sub>SaaSHub is a trademark of its respective owner. This repository is not affiliated with or endorsed by SaaSHub. Examples are released under the MIT license.</sub>
