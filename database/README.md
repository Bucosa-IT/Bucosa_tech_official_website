# Database

Cloudflare D1 (SQLite) schema and migrations. The initial migration creates:
- `projects` — project descriptions, links, media URL metadata, featured flag and publication status.
- `members` — member profiles and publication status.
- `programs` — programme content.
- `contact_messages` — public contact form submissions.
- `site_content` — editable page copy.
- `site_settings` — public site settings.

## Create and migrate the database

From `backend/`:

```bash
npx wrangler d1 create bucosa-tech-db
# Copy the returned database_id into wrangler.toml
npx wrangler d1 migrations apply bucosa-tech-db --local
npx wrangler d1 migrations apply bucosa-tech-db --remote
```

The schema is defined in `migrations/0001_initial.sql`. Do not insert invented member or project records. Add actual organizational content through the admin API.

D1 stores structured records. Image fields currently store URLs; R2-backed upload workflows have not yet been implemented.
