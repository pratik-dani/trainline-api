"""Trainline API: journeys (/v1/trainline/journeys).

    pip install requests
    API_KEY=sk_live_... python journeys.py
"""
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
