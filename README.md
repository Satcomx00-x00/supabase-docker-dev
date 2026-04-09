# supabase-docker-dev

Minimal self-contained Supabase dev stack — Docker Compose, works out of the box.

## Services

| Service | Container | Port |
|---------|-----------|------|
| PostgreSQL + pgvector | supabase-postgres | 5432 |
| Kong API Gateway | supabase-kong | 8000 (HTTP), 8443 (HTTPS) |
| GoTrue (Auth) | supabase-auth | — |
| PostgREST (REST API) | supabase-rest | — |
| Realtime | supabase-realtime | — |
| Storage API | supabase-storage | — |
| imgproxy | supabase-imgproxy | — |
| pg-meta | supabase-meta | — |
| Studio (Dashboard) | supabase-studio | 3003 |

## Quick Start

### 1. Configure environment

```bash
cp .env.example .env
```

Edit `.env` and set at minimum:
- `JWT_SECRET` — at least 32 characters
- `ANON_KEY` — anon JWT signed with your `JWT_SECRET`
- `SERVICE_ROLE_KEY` — service role JWT signed with your `JWT_SECRET`

> Generate JWTs at https://supabase.com/docs/guides/self-hosting/docker#generate-api-keys

### 2. Start the stack

```bash
make up
# or
docker compose up -d
```

### 3. Access

- **Studio**: http://localhost:3003
- **API / Kong**: http://localhost:8000
- **Postgres**: `postgresql://postgres:postgres@localhost:5432/postgres`

## Make Targets

```
make up        # Start all services (detached)
make down      # Stop and remove containers
make restart   # Down + up
make logs      # Follow logs (last 100 lines)
make ps        # Show running containers
make reset     # Full wipe (volumes) + restart
```

## Structure

```
.
├── docker-compose.yml
├── .env.example
├── Makefile
└── infra/
    └── supabase/
        ├── migrations/
        │   └── 20221208132122_backfill_email_last_sign_in_at.up.sql
        └── volumes/
            └── api/
                └── kong.yml
```
