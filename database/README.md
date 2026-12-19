# Database

Database schema, migrations, seed utilities, and relationship documentation.

## Proposed storage
- Cloudflare D1 for relational application data.
- Cloudflare R2 for uploaded images and other media objects.
- Drizzle ORM for schema definitions and migrations.

## Planned entities
- members
- projects
- project_images
- project_members
- project_categories
- programs
- contact_messages
- site_content
- site_settings
- Better Auth-managed authentication tables and administrator role data

## Data principles
- One source of truth for editable website content.
- Use normalized relations for project contributors and categories.
- Store R2 object keys and metadata in D1, not image binaries.
- Add appropriate foreign keys, uniqueness constraints, indexes, and migration history.
- Public API queries expose published records only.

The detailed schema will be finalized before migrations are created.
