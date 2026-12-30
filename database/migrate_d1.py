#!/usr/bin/env python3
"""Push database/catering_db.d1.sql to Cloudflare D1 using environment variables."""
import json
import os
import sys
import urllib.error
import urllib.request


def load_dotenv(path=".env"):
    if not os.path.isfile(path):
        return
    with open(path, "r", encoding="utf-8") as f:
        for raw in f:
            line = raw.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, v = line.split("=", 1)
            k = k.strip()
            v = v.strip().strip('"').strip("'")
            if k and k not in os.environ:
                os.environ[k] = v


def main():
    load_dotenv()
    account_id = os.environ.get("D1_ACCOUNT_ID", "").strip()
    database_id = os.environ.get("D1_DATABASE_ID", "").strip()
    api_token = os.environ.get("D1_API_TOKEN", "").strip()

    if not account_id or not database_id or not api_token:
        print("Error: D1_ACCOUNT_ID, D1_DATABASE_ID, and D1_API_TOKEN must be set.", file=sys.stderr)
        sys.exit(1)

    sql_path = os.path.join(os.path.dirname(__file__), "catering_db.d1.sql")
    with open(sql_path, "r", encoding="utf-8") as f:
        sql = f.read()

    url = f"https://api.cloudflare.com/client/v4/accounts/{account_id}/d1/database/{database_id}/query"
    req = urllib.request.Request(
        url,
        data=json.dumps({"sql": sql}).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {api_token}",
            "Content-Type": "application/json",
            "User-Agent": "catering-d1-migrator/1.0",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            data = json.loads(resp.read().decode("utf-8"))
            print(f"Success: {data.get('success')} (statements: {len(data.get('result', []))})")
    except urllib.error.HTTPError as exc:
        print(f"HTTP {exc.code}: {exc.read().decode('utf-8')}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
