# Trainline API

Trainline API for stations, journey search, fare calendars, ticket options, calling points and cards as JSON. 15 endpoints, 1 credit per successful call.

This repo has runnable Python, JavaScript and cURL examples for every Trainline endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/trainline?utm_source=github&utm_medium=referral&utm_campaign=trainline-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/trainline/journeys?origin=urn%3Atrainline%3Ageneric%3Aloc%3AEUS1444gb&destination=urn%3Atrainline%3Ageneric%3Aloc%3AMAN2968gb&date=2027-01-03" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/journeys.json`](samples/journeys.json):

```json
{
  "success": true,
  "data": {
    "origin": "urn:trainline:generic:loc:EUS1444gb",
    "destination": "urn:trainline:generic:loc:MAN2968gb",
    "journey_type": "single",
    "currency": "GBP",
    "transport_mode": "all",
    "search_id": "fb277616-9b9c-4b6c-8511-31c3165c6e72",
    "expires_at": "2026-11-12T13:33:03+00:00",
    "requires_inward_call": false,
    "journey_count": 12,
    "journeys": [
      {
        "id": "59d6b6b1-7c07-4f39-9afd-c9fcf2dcdf6b",
        "departure_time": "2026-12-12T09:13:00+00:00",
        "arrival_time": "2026-12-12T11:19:00+00:00",
        "duration_minutes": 126,
        "distance_km": 280,
        "changes": 0,
        "carriers": [
          {
            "code": "urn:trainline:atoc:carrier:VT",
            "name": "Avanti West Coast"
          }
        ],
        "legs": [
          {
            "origin": "…",
            "destination": "…",
            "departure_time": "2026-12-12T09:13:00+00:00",
            "arrival_time": "2026-12-12T11:19:00+00:00",
            "departure_platform": "13",
            "arrival_platform": "5",
            "carrier": "…",
            "transport_mode": "train",
            "duration_minutes": 126,
            "distance_km": 280,
            "timetable_id": "W33743",
            "train_number": "VT709700",
  ...
```

## Endpoints

15 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Cards](https://docs.perceptlayer.com/api-reference/trainline/cards?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/cards` | none | [sample](samples/cards.json) |
| [Cards Discounts](https://docs.perceptlayer.com/api-reference/trainline/cards-discounts?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/cards-discounts` | none | [sample](samples/cards-discounts.json) |
| [Fares Best](https://docs.perceptlayer.com/api-reference/trainline/fares-best?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/fares-best` | none | [sample](samples/fares-best.json) |
| [Fares Calendar](https://docs.perceptlayer.com/api-reference/trainline/fares-calendar?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/fares-calendar` | `origin`, `destination`, `date_from`, `date_to` | [sample](samples/fares-calendar.json) |
| [Fares Calendar Return](https://docs.perceptlayer.com/api-reference/trainline/fares-calendar-return?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/fares-calendar-return` | `origin`, `destination`, `date_from`, `date_to`, `return_from`, `return_to` | [sample](samples/fares-calendar-return.json) |
| [Fares Calendar Times](https://docs.perceptlayer.com/api-reference/trainline/fares-calendar-times?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/fares-calendar-times` | `origin`, `destination`, `date_from`, `date_to` | [sample](samples/fares-calendar-times.json) |
| [Journeys](https://docs.perceptlayer.com/api-reference/trainline/journeys?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys` | `origin`, `destination`, `date` | [sample](samples/journeys.json) |
| [Journeys Calling Points](https://docs.perceptlayer.com/api-reference/trainline/journeys-calling-points?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-calling-points` | `timetable_id`, `carrier`, `departure_time`, `origin`, `destination` | [sample](samples/journeys-calling-points.json) |
| [Journeys Local Transport](https://docs.perceptlayer.com/api-reference/trainline/journeys-local-transport?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-local-transport` | `search_id` | [sample](samples/journeys-local-transport.json) |
| [Journeys Page](https://docs.perceptlayer.com/api-reference/trainline/journeys-page?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-page` | `search_id` | [sample](samples/journeys-page.json) |
| [Journeys Price Prediction](https://docs.perceptlayer.com/api-reference/trainline/journeys-price-prediction?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-price-prediction` | `search_id`, `journey_id` | [sample](samples/journeys-price-prediction.json) |
| [Journeys Return](https://docs.perceptlayer.com/api-reference/trainline/journeys-return?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-return` | `search_id`, `journey_id` | [sample](samples/journeys-return.json) |
| [Journeys Ticket Options](https://docs.perceptlayer.com/api-reference/trainline/journeys-ticket-options?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/journeys-ticket-options` | `search_id`, `outward_journey_id` | [sample](samples/journeys-ticket-options.json) |
| [Stations](https://docs.perceptlayer.com/api-reference/trainline/stations?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/stations` | `query` | [sample](samples/stations.json) |
| [Stations Nearby](https://docs.perceptlayer.com/api-reference/trainline/stations-nearby?utm_source=github&utm_medium=referral&utm_campaign=trainline-api) | `GET /v1/trainline/stations-nearby` | `station_id` | [sample](samples/stations-nearby.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/trainline/journeys?utm_source=github&utm_medium=referral&utm_campaign=trainline-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Trainline API returns Trainline rail and coach data as JSON through 15 endpoints. Most of them accept `currency` (GBP or EUR).

- **Stations:** `stations` takes a `query`, with `limit` and `locale`; `stations-nearby` takes a `station_id`, with `window` (0000-0600, 0600-1200, 1200-1800 or 1800-2400) and `locale`.
- **Journey search:** `journeys` takes an `origin`, `destination` and `date`, with `time`, `journey_type` (single, return or open_return), `return_date`, `return_time`, `adults`, `children`, `child_age` and `transport_mode` (all, train or coach).
- **Journey details:** `journeys-page`, `journeys-return`, `journeys-ticket-options`, `journeys-price-prediction` and `journeys-local-transport` take a `search_id`. `journeys-return` and `journeys-price-prediction` also take a `journey_id`, and `journeys-ticket-options` an `outward_journey_id` (with an optional `inward_journey_id`). `journeys-calling-points` takes a `timetable_id`, `carrier`, `departure_time`, `origin` and `destination`.
- **Fare calendars:** `fares-calendar` and `fares-calendar-times` take an `origin`, `destination`, `date_from` and `date_to`; `fares-calendar-return` adds `return_from` and `return_to`. `fares-best` takes no parameters.
- **Cards:** `cards` and `cards-discounts` take no parameters.

## Examples

### Python

[`examples/python/journeys.py`](examples/python/journeys.py)

```python
import json
import os
from datetime import date, timedelta

import requests

def in_days(n):
    return (date.today() + timedelta(days=n)).isoformat()

params = {
    "origin": "urn:trainline:generic:loc:EUS1444gb",
    "destination": "urn:trainline:generic:loc:MAN2968gb",
    "date": in_days(28),
}

response = requests.get(
    "https://api.perceptlayer.com/v1/trainline/journeys",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/journeys.mjs`](examples/javascript/journeys.mjs)

```js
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
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Trainline endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=trainline-api).

## Use cases

- Watch single and return fares on a route across a range of dates
- Compare train and coach options on a route with `transport_mode`
- Look up stations by name for a travel planner or booking tool
- List the calling points of a chosen service
- Get a price prediction and ticket options for a chosen journey

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=trainline-api).

## FAQ

#### Do I need a Trainline API key?

No. You call this Trainline API with your Perceptlayer key in the `X-API-Key` header, with no Trainline login.

#### How much does the Trainline API cost?

Each successful call costs one credit. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side.

#### Can I search coach journeys too?

Yes. `journeys`, `journeys-page` and `journeys-return` take `transport_mode`, set to all, train or coach.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=trainline-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=trainline-api).
