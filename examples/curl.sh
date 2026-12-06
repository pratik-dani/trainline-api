#!/usr/bin/env bash
# Every Trainline endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Cards
curl -s "https://api.perceptlayer.com/v1/trainline/cards" -H "X-API-Key: $API_KEY"

# Cards Discounts
curl -s "https://api.perceptlayer.com/v1/trainline/cards-discounts" -H "X-API-Key: $API_KEY"

# Fares Best
curl -s "https://api.perceptlayer.com/v1/trainline/fares-best" -H "X-API-Key: $API_KEY"

# Fares Calendar
curl -s "https://api.perceptlayer.com/v1/trainline/fares-calendar?origin=urn%3Atrainline%3Ageneric%3Aloc%3AEUS1444gb&destination=urn%3Atrainline%3Ageneric%3Aloc%3AMAN2968gb&date_from=2027-01-09&date_to=2027-01-16" -H "X-API-Key: $API_KEY"

# Fares Calendar Return
curl -s "https://api.perceptlayer.com/v1/trainline/fares-calendar-return?origin=urn%3Atrainline%3Ageneric%3Aloc%3A182gb&destination=urn%3Atrainline%3Ageneric%3Aloc%3A115gb&date_from=2027-01-04&date_to=2027-01-06&return_from=2027-01-07&return_to=2027-01-09" -H "X-API-Key: $API_KEY"

# Fares Calendar Times
curl -s "https://api.perceptlayer.com/v1/trainline/fares-calendar-times?origin=urn%3Atrainline%3Ageneric%3Aloc%3AEUS1444gb&destination=urn%3Atrainline%3Ageneric%3Aloc%3AMAN2968gb&date_from=2027-01-09&date_to=2027-01-16" -H "X-API-Key: $API_KEY"

# Journeys
curl -s "https://api.perceptlayer.com/v1/trainline/journeys?origin=urn%3Atrainline%3Ageneric%3Aloc%3AEUS1444gb&destination=urn%3Atrainline%3Ageneric%3Aloc%3AMAN2968gb&date=2027-01-03" -H "X-API-Key: $API_KEY"

# Journeys Calling Points
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-calling-points?timetable_id=W34038&carrier=urn%3Atrainline%3Aatoc%3Acarrier%3AVT&departure_time=2026-11-03T09%3A13%3A00%2B00%3A00&origin=urn%3Atrainline%3Aatoc%3Aloc%3AEUS1444&destination=urn%3Atrainline%3Aatoc%3Aloc%3AMAN2968" -H "X-API-Key: $API_KEY"

# Journeys Local Transport
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-local-transport?search_id=f54816d3-560c-467b-a320-a1c6f4ac7e80&alternative_ids%5B%5D=c581b7f5-0d49-4cb6-bd57-3595060483fc" -H "X-API-Key: $API_KEY"

# Journeys Page
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-page?search_id=f54816d3-560c-467b-a320-a1c6f4ac7e80" -H "X-API-Key: $API_KEY"

# Journeys Price Prediction
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-price-prediction?search_id=1ab6ab81-b316-4f2e-ba21-df3055a8e3cc&journey_id=785924f2-9819-4468-9ca7-eee4855546bd" -H "X-API-Key: $API_KEY"

# Journeys Return
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-return?search_id=fcbba243-56d7-4231-ae41-861a8f2b1a16&journey_id=journey-fe3cae6a-d5db-4b3b-8d62-df91c8c0cc18&alternative_ids%5B%5D=b12aa62d-7661-455f-845f-9e5a7336b04b%25alternative-de0d7264-60a5-45db-9f15-49df07108ba6" -H "X-API-Key: $API_KEY"

# Journeys Ticket Options
curl -s "https://api.perceptlayer.com/v1/trainline/journeys-ticket-options?search_id=f54816d3-560c-467b-a320-a1c6f4ac7e80&outward_journey_id=c7ffaa12-7489-4d22-9fac-cc2edb0fbaed" -H "X-API-Key: $API_KEY"

# Stations
curl -s "https://api.perceptlayer.com/v1/trainline/stations?query=london" -H "X-API-Key: $API_KEY"

# Stations Nearby
curl -s "https://api.perceptlayer.com/v1/trainline/stations-nearby?station_id=urn%3Atrainline%3Ageneric%3Aloc%3AEUS1444gb" -H "X-API-Key: $API_KEY"
