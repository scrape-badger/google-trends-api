// Get five years of interest worldwide with the ScrapeBadger Google Trends API.
//
// One term, no `geo` (worldwide) and a five-year range, which Google returns as weekly
// points.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/interest-5y.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/interest

const params = new URLSearchParams({
  q: 'bitcoin',
  date: 'today 5-y',
});

const response = await fetch(`https://scrapebadger.com/v1/google/trends/interest?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
