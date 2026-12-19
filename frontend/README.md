# Frontend

React + TypeScript + Vite public website and administration interface.

## Local development

```bash
npm install
cp .env.example .env.local
npm run dev
```

Set `VITE_API_URL` to the Hono API origin. Build with `npm run build`; output is written to `dist/`.

## Implemented pages
Home, About, Members, Marketplace, and Contact. Public project/member/program/site content is requested from the API; unpublished records are not returned by public endpoints.

## Admin
Open Administration from the navigation and authenticate with the API key configured as the backend Worker secret. The initial admin screen supports project create/edit/archive and displays member records. The API also exposes member management and contact-message endpoints; their complete admin screens are not yet included.

The current admin key flow is an initial development gate, not a production multi-user identity system. Do not expose the key or commit it to source control.
