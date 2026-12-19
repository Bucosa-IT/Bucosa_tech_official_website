# Frontend

The public Bucosa Tech website and the administration interface.

## Proposed stack
- React + TypeScript + Vite
- Tailwind CSS
- React Router
- Shared design tokens and reusable UI components
- PWA support (added after the core application)

## Responsibilities
- Render the approved responsive public UI.
- Render a separate, responsive administration UI.
- Load all editable website content through the backend API.
- Never hardcode database-managed projects, members, programs, contact details, or page copy into UI components.

## Public pages
Home, About, Members, Marketplace, Project Details, and Contact.

## Admin areas
Overview, Members, Projects, Categories, Programs, Messages, Site Content, Administrators, and Settings.

## Data rule
Public pages consume published records only. Draft and archived records remain private to authorized administrators.
