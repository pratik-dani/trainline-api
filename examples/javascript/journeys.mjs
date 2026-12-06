// Trainline API: journeys (/v1/trainline/journeys).
// Node.js 18+:  API_KEY=sk_live_... node journeys.mjs

const inDays = (n) => new Date(Date.now() + n * 86_400_000).toISOString().slice(0, 10);

const url = new URL("https://api.perceptlayer.com/v1/trainline/journeys");
url.searchParams.set("origin", "urn:trainline:generic:loc:EUS1444gb");
url.searchParams.set("destination", "urn:trainline:generic:loc:MAN2968gb");
url.searchParams.set("date", inDays(28));

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
