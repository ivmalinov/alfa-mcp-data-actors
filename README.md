# ALFA Zero-Browser MCP Data Servers & Apify Actors (5-in-1 Suite)

[![Apify Store](https://img.shields.io/badge/Apify_Store-alfa__project-00B4D8?style=flat-square)](https://apify.com/alfa_project)
[![MCP Protocol](https://img.shields.io/badge/MCP-Streamable_HTTP_JSON--RPC_2.0-7C3AED?style=flat-square)](#-quick-start-claude-desktop--cursor--windsurf)
[![Memory](https://img.shields.io/badge/RAM-256_MB_Zero--Browser-10B981?style=flat-square)](#-verified-live-benchmarks)
[![Pricing](https://img.shields.io/badge/Pricing-Pay--Per--Event_%240_Start_Fee-F59E0B?style=flat-square)](#-included-mcp-servers--actors)

Five production-tested, **zero-browser** data extraction and B2B enrichment servers running in **Dual Mode** (**Batch Runs** + **Live Standby REST & Streamable HTTP MCP** at `256 MB` RAM) on [Apify](https://apify.com/).

No Playwright overhead, no mandatory residential proxies, **$0 actor start fee**, and strict Pay-Per-Event (`maxTotalChargeUsd`) budget protection.

---

## Included MCP Servers & Actors

| # | Vertical | Actor / MCP Server | Live Standby MCP Endpoint | Verified Directories | Pricing (PPE, $0 Start Fee) | MCP Tools |
|---|---|---|---|---|---|---|
| **1** | **Jobs & Hiring** | **[Multi-ATS Career Site & Jobs Scraper](https://apify.com/alfa_project/multi-ats-career-jobs-scraper)** | `https://alfa-project--multi-ats-career-jobs-scraper.apify.actor/mcp` | [![Glama](https://glama.ai/mcp/connectors/io.github.ivmalinov/multi-ats-career-jobs-scraper/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.ivmalinov/multi-ats-career-jobs-scraper) · [mcpservers.org](https://mcpservers.org/servers/apify-com-alfaproject-multi-ats-career-jobs-scraper) | `$2.50 / 1,000` jobs *(ATS auto-detect FREE)* | `detect_company_ats`, `search_ats_jobs` |
| **2** | **eCommerce** | **[Live Shopify Store Analyzer & Enricher](https://apify.com/alfa_project/live-shopify-store-analyzer-enricher)** | `https://alfa-project--live-shopify-store-analyzer-enricher.apify.actor/mcp` | [![Glama](https://glama.ai/mcp/connectors/io.github.ivmalinov/live-shopify-store-analyzer-enricher/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.ivmalinov/live-shopify-store-analyzer-enricher) · [mcpservers.org](https://mcpservers.org/servers/apify-com-alfaproject-live-shopify-store-analyzer-enricher) | `$3.50 / 1,000` stores | `analyze_shopify_store`, `analyze_shopify_stores` |
| **3** | **B2B Leads / AI** | **[Website Contact, Tech Stack, MX & AI Enricher](https://apify.com/alfa_project/website-contact-tech-enricher)** | `https://alfa-project--website-contact-tech-enricher.apify.actor/mcp` | [![Glama](https://glama.ai/mcp/connectors/io.github.ivmalinov/website-contact-tech-enricher/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.ivmalinov/website-contact-tech-enricher) · [mcpservers.org](https://mcpservers.org/servers/apify-com-alfaproject-website-contact-tech-enricher) | `$2.00 / 1,000` domains | `enrich_website`, `enrich_websites`, `check_domain_dns_and_ai_readiness` |
| **4** | **Mobile Apps** | **[App Store & Google Play Scraper](https://apify.com/alfa_project/app-store-google-play-scraper)** | `https://alfa-project--app-store-google-play-scraper.apify.actor/mcp` | [![Glama](https://glama.ai/mcp/connectors/io.github.ivmalinov/app-store-google-play-scraper/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.ivmalinov/app-store-google-play-scraper) · [mcpservers.org](https://mcpservers.org/servers/apify-com-alfaproject-app-store-google-play-scraper) | `$2.00 / 1k` apps + `$0.25 / 1k` reviews | `search_apps`, `get_app_details`, `get_app_reviews`, `get_top_charts` |
| **5** | **News / RAG** | **[Google News, RSS & Full-Text Markdown API](https://apify.com/alfa_project/google-news-rss-article-scraper)** | `https://alfa-project--google-news-rss-article-scraper.apify.actor/mcp` | [![Glama](https://glama.ai/mcp/connectors/io.github.ivmalinov/google-news-rss-article-scraper/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.ivmalinov/google-news-rss-article-scraper) · [mcpservers.org](https://mcpservers.org/servers/apify-com-alfaproject-google-news-rss-article-scraper) | `$1.50 / 1,000` articles *(URL decode + Markdown included)* | `search_google_news`, `get_top_news`, `fetch_rss_feeds`, `extract_article_markdown` |

> **Free Apify Starter Credits:** New Apify accounts include **$5/month in free usage** ([sign up here](https://apify.com/)) — enough for **2,000+ enriched B2B domains**, **3,300+ full-text Markdown news articles**, or **2,000+ structured ATS job listings** every month at `$0` out-of-pocket.

---

## Quick Start: Claude Desktop / Cursor / Windsurf

Add any (or all 5) servers directly to `claude_desktop_config.json` or `.cursor/mcp.json` (ready-to-use files are in [`mcp-configs/`](./mcp-configs/)):

```json
{
  "mcpServers": {
    "alfa-multi-ats-jobs": {
      "url": "https://alfa-project--multi-ats-career-jobs-scraper.apify.actor/mcp",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    },
    "alfa-shopify-analyzer": {
      "url": "https://alfa-project--live-shopify-store-analyzer-enricher.apify.actor/mcp",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    },
    "alfa-website-enricher": {
      "url": "https://alfa-project--website-contact-tech-enricher.apify.actor/mcp",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    },
    "alfa-app-store-scraper": {
      "url": "https://alfa-project--app-store-google-play-scraper.apify.actor/mcp",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    },
    "alfa-google-news-rss": {
      "url": "https://alfa-project--google-news-rss-article-scraper.apify.actor/mcp",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    }
  }
}
```

### Single-URL Alternative (Apify Hosted MCP Gateway)
```json
{
  "mcpServers": {
    "alfa-all-5-actors": {
      "url": "https://mcp.apify.com/?tools=actors,alfa_project~multi-ats-career-jobs-scraper,alfa_project~live-shopify-store-analyzer-enricher,alfa_project~website-contact-tech-enricher,alfa_project~app-store-google-play-scraper,alfa_project~google-news-rss-article-scraper",
      "headers": { "Authorization": "Bearer YOUR_APIFY_TOKEN" }
    }
  }
}
```

---

## Quick Start: n8n / Make / REST API (`cURL`)

Ready-to-import **end-to-end production n8n workflows** (20 nodes each, zero polling, `Google Sheets + Apify Standby + OpenAI + Slack/Gmail`) are included in [`n8n-workflows/`](./n8n-workflows/):
1. `n8n-b2b-lead-enrichment-pipeline.json` — Enrich company domains (`Website Enricher`) + detect active hiring (`Multi-ATS Jobs`), score ICP `0–100`, draft personalized `gpt-4o-mini` cold emails, alert Slack, and sync back to Google Sheets.
2. `n8n-daily-ai-news-markdown-digest.json` — Read active watchlist topics/RSS feeds from Google Sheets, fetch decoded Google News + full-text Markdown, deduplicate against `ArticleArchive`, synthesize a daily executive briefing with `gpt-4o-mini`, and deliver to Slack + Gmail.
3. `n8n-shopify-prospect-qualifier.json` — Verify live Shopify / Shopify Plus stores from Google Sheets, score `0–100` agency stack gaps (Klaviyo, SMS, Reviews, Paid Ads), draft tailored e-commerce pitches with `gpt-4o-mini`, alert Slack, and sync results back to Google Sheets.

See [`examples/curl-cheatsheet.sh`](./examples/curl-cheatsheet.sh) for copy-paste `cURL` REST & JSON-RPC 2.0 MCP calls for all 5 servers.

---

## Verified Live Benchmarks (`256 MB` RAM, Zero Browser)

| Actor | Live Cloud Standby Latency | Batch Verification Benchmark |
|---|---|---|
| **#1 Multi-ATS Jobs** | `669ms` (`linear.app`, 32 Ashby jobs) | `21/21` companies (`100%`), `4,888` jobs in `5.8s` |
| **#2 Shopify Analyzer** | `2.79s` (`allbirds.com`, 5 apps) | `20/20` stores (`100%`) in `11.5s`, `95%` catalogs, `80%` emails |
| **#3 Website Enricher** | `2.80s` (`cal.com`, 4 emails, SEO 100, AI 100) | `20/20` domains (`100%`) in `10.4s`, `100%` MX, `95%` socials, `65%` `llms.txt` |
| **#4 App Store & Google Play** | `161ms` (`notion.id`, 45.59M installs) | `20/20` apps (`10` iOS + `10` Android) in `3.98s` + `300` reviews |
| **#5 Google News & RSS** | `8.24s` (`OpenAI`, 10/10 real URLs, 8/10 Markdown) | `20/20` articles (`100%` decoded URLs, avg `483` words) in `15.97s` |

---

## License

MIT License — configuration templates, n8n workflows, and integration examples are free to use and adapt.
