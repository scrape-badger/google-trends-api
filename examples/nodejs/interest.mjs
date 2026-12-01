// Compare interest over time with the ScrapeBadger Google Trends API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/interest.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/google/google-trends/interest

const params = new URLSearchParams({
  q: 'chatgpt,gemini,claude',
  geo: 'US',
  date: 'today 12-m',
});

const response = await fetch(`https://scrapebadger.com/v1/google/trends/interest?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
