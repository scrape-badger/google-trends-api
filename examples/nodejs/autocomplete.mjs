// Find the Trends topic for a term with the ScrapeBadger Google Trends API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/autocomplete.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/topic-autocomplete

const params = new URLSearchParams({
  q: 'tesla',
});

const response = await fetch(`https://scrapebadger.com/v1/google/trends/autocomplete?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
