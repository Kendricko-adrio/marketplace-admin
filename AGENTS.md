# AGENTS.md — marketplace-admin

## Tech Stack

- Next.js 16.1.1 + React 19 + TypeScript (strict)
- Tailwind CSS 3 + shadcn/ui
- Drizzle ORM (schema dari `src/db/marketplace-db/`)
- Better Auth (Drizzle adapter)
- Port dev: **3001**

## Dev Setup

1. `docker compose up -d` — starts PostgreSQL 16 on port 5432 (dari repo marketplace)
2. `cp .env.example .env` — fill DATABASE_URL
3. Install node_modules: `npm install`
4. Sync DB schema: `bash scripts/sync-schema.sh`
5. `npm run dev`

## Database

- Schema lives in `src/db/marketplace-db/` (git subtree)
- **DO NOT** run `db:push` or `db:migrate` from this repo
- Admin repo is **NOT** the schema owner
- For Drizzle Studio: `npm run db:studio`

## Auth

- Better Auth catch-all: `src/app/api/auth/[...all]/route.ts`
- Users have role: `customer` | `admin` | `staff`
- Admin middleware guards `/admin/*`
- Same DB as store = shared users table

## Path Alias

- `@/*` → `./src/*`
- `@db/*` → `./src/db/marketplace-db/src/*`

## Conventions

- shadcn/ui in `src/components/ui/`
- Admin-specific components in `src/components/`
- Server Actions in `src/app/admin/actions/`
- API routes in `src/app/api/admin/*` and `src/app/api/auth/*`
