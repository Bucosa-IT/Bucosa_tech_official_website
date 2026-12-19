# Backend

The API and server-side application logic.

## Proposed stack
- TypeScript
- Hono
- Cloudflare Workers
- Drizzle ORM
- Better Auth (subject to deployment compatibility verification)

## Responsibilities
- Provide validated API endpoints for public and admin interfaces.
- Enforce authentication and role-based authorization on the server.
- Validate all incoming data.
- Handle secure image upload authorization and R2 object metadata.
- Return published content to public endpoints only.
- Support contact form submissions and admin message management.

## Security
No public admin registration. Provision the first administrator deliberately. Never expose secrets or storage credentials in frontend code.
