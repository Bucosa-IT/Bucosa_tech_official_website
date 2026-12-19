# Backend API

Hono application deployed to Cloudflare Workers, with Cloudflare D1 as its database.

## Local setup

```bash
npm install
cp .dev.vars.example .dev.vars
# Replace ADMIN_API_KEY with a long random secret
npx wrangler dev
```

Configure `database_id` in `wrangler.toml` and apply migrations from `../database/migrations`.

## API

Public: `GET /api/health`, `GET /api/projects`, `GET /api/projects/:slug`, `GET /api/members`, `GET /api/programs`, `GET /api/content`, `GET /api/settings`, `POST /api/contact`.

Protected by the `ADMIN_API_KEY` Worker secret (Bearer token): `POST /api/admin/verify`, `GET /api/admin/overview`, `GET/POST /api/admin/projects`, `PUT/DELETE /api/admin/projects/:id`, `GET/POST/PUT /api/admin/members`, `GET /api/admin/messages`, `PATCH /api/admin/messages/:id`, and `PUT /api/admin/content/:key`.

The current administrator gate is a single shared secret intended for initial development. It is not a multi-user account/role system. Before a public production launch, replace it with individual administrator accounts, secure session cookies, CSRF protections, rate limiting and audited role-based authorization. Configure `APP_ORIGIN` to the exact deployed frontend origin.
