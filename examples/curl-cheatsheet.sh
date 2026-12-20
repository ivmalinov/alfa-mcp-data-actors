#!/usr/bin/env bash
# ALFA Zero-Browser Standby REST & MCP Server cURL Cheatsheet
# Replace YOUR_APIFY_TOKEN with your token from https://console.apify.com/settings/integrations
export APIFY_TOKEN="${APIFY_TOKEN:-YOUR_APIFY_TOKEN}"

# ------------------------------------------------------------------
# 1. Multi-ATS Career Site & Jobs Scraper (Greenhouse, Lever, Ashby, SmartRecruiters, Workable)
# ------------------------------------------------------------------
curl -s "https://alfa-project--multi-ats-career-jobs-scraper.apify.actor/?target=linear.app&maxTotalJobs=5" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" | jq '.summary, (.jobs[0] | {title, workMode, salaryRaw, skills})'

curl -s -X POST "https://alfa-project--multi-ats-career-jobs-scraper.apify.actor/mcp" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"detect_company_ats","arguments":{"target":"stripe.com"}}}'

# ------------------------------------------------------------------
# 2. Live Shopify Store Analyzer, App & Contact Enricher
# ------------------------------------------------------------------
curl -s "https://alfa-project--live-shopify-store-analyzer-enricher.apify.actor/?target=allbirds.com" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" | jq '.stores[0] | {domain, isShopifyPlus, appCount, installedApps, primaryEmail}'

# ------------------------------------------------------------------
# 3. Website Contact, Tech Stack, Email MX & AI-Readiness Enricher
# ------------------------------------------------------------------
curl -s "https://alfa-project--website-contact-tech-enricher.apify.actor/?target=cal.com&includeRdap=false" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" | jq '.records[0] | {domain, primaryEmail, emailProvider, technologies, seoScore, aiReadinessScore, hasLlmsTxt}'

# ------------------------------------------------------------------
# 4. App Store & Google Play Scraper: Apps, Charts & Reviews
# ------------------------------------------------------------------
curl -s "https://alfa-project--app-store-google-play-scraper.apify.actor/?target=notion.id" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" | jq '.apps[0] | {title, rating, realInstalls, developerEmail, developerDomain}'

# ------------------------------------------------------------------
# 5. Google News, RSS & Full-Text Article Scraper (Markdown API)
# ------------------------------------------------------------------
curl -s "https://alfa-project--google-news-rss-article-scraper.apify.actor/?query=OpenAI&timeRange=7d&maxArticles=5&extractFullText=true" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" | jq '.summary, (.articles[0] | {title, url, urlDecoded, wordCount, sentiment})'
