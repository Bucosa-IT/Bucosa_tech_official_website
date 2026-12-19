# Bucosa Tech Official Website

Database-driven public website and administration MVP.

## Repository
- `frontend/` — React + TypeScript + Vite public site and admin workspace.
- `backend/` — Hono API for Cloudflare Workers.
- `database/` — Cloudflare D1 schema and SQL migrations.
- `assets/` — UI reference gallery.

## Implemented
- Responsive public Home, About, Members, Marketplace and Contact pages.
- Public content is retrieved from API endpoints backed by D1; only published projects, members and programmes are exposed.
- Contact form submissions are stored in D1.
- Admin project create/edit/archive workflow.
- Admin API endpoints for member records, contact messages, site content and overview metrics.
- Draft, published and archived project/member states.

## Local setup
See `frontend/README.md`, `backend/README.md`, and `database/README.md`. Create a D1 database, apply migrations, configure `ADMIN_API_KEY` as a local Worker secret, then run the API and Vite frontend.

## Current implementation boundary
This is an initial functional MVP, not a production-ready launch. The repository does not contain deployed Cloudflare resources or credentials. The admin uses a single shared API key rather than individual accounts/roles. Full member/program/content administration screens, R2 media uploads, stronger authentication, rate limiting, automated tests and production deployment configuration remain to be completed before launch.
