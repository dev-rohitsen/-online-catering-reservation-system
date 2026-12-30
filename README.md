# Online Catering Reservation System

PHP web application migrated to **Cloudflare D1** and configured for **Render** deployment via Docker.

## Architecture
- **App Runtime:** PHP 8.2 + Apache (`Dockerfile`, `render.yaml`)
- **Database:** Cloudflare D1 (SQLite over Cloudflare REST API via `classes/DBConnection.php`)
- **Schema & Seed:** `database/catering_db.d1.sql` (migrated via `database/migrate_d1.py`)
- **Health Check:** `/health.php` (liveness) and `/health.php?db=1` (verifies Cloudflare D1 query)

## Environment Variables
Copy `.env.example` to `.env` for local usage, or set these in Render Dashboard -> **Environment**:

| Variable | Description |
| --- | --- |
| `DB_DRIVER` | `d1` (uses Cloudflare D1; falls back to `mysql` if unset and D1 creds omitted) |
| `D1_ACCOUNT_ID` | Cloudflare Account ID |
| `D1_DATABASE_ID` | Cloudflare D1 Database UUID |
| `D1_API_TOKEN` | Cloudflare API Token with D1 Edit permissions |
| `APP_URL` | Optional public URL (auto-detected from request host/proto if omitted) |

## Deploying to Render
1. Push this repository to GitHub.
2. In Render, choose **New + -> Blueprint** (uses `render.yaml`) or **New + -> Web Service** (Docker runtime).
3. Add `D1_ACCOUNT_ID`, `D1_DATABASE_ID`, and `D1_API_TOKEN` in Render's Environment Variables.
4. Deploy. Verify `/health.php?db=1` returns `{"status":"ok","driver":"d1",...}`.

## Re-running Database Migration
```bash
python database/migrate_d1.py
```
