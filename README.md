# Hail Digitals Integrated POS — Stage 1

Initial project foundation for Hail Digitals' combined printing and gaming POS.

## Included
- Responsive dashboard shell for Android, tablets and computers
- Hail Digitals logo stored at `public/assets/logo.webp`
- PWA manifest and service worker for caching the application shell
- Express server and `/api/health` endpoint
- PostgreSQL starter schema
- Eight preconfigured gaming stations with proposed five-minute rates
- Render deployment blueprint

## Important limitations
This is a starter foundation, not yet a live POS. Sales entry, authentication, timers, receipts, competition management, expense reports and reliable offline transaction synchronisation are future stages. Do not use it to record real customer transactions until those features and security controls are implemented and tested.

The service worker currently caches the app shell only. It does not save sales offline or synchronise transactions. Dashboard figures are placeholders. The gaming rates are proposed defaults and should be confirmed before operational use.

## Requirements
- Node.js 20 or newer
- PostgreSQL for later database-backed stages

## Run locally
1. Extract the ZIP.
2. Open a terminal in the `hail_digitals_pos` folder.
3. Run `npm install`.
4. Copy `.env.example` to `.env`.
5. Run `npm start`.
6. Open `http://localhost:3000`.

The Stage 1 dashboard starts without a database connection. Database integration comes in a later stage.

## GitHub
Create a repository named `hail_digitals_pos`. Upload the contents of this folder, not the ZIP file itself. Keep the repository private while the system is under development. Never commit `.env`, passwords, or secrets.

## Render
The included `render.yaml` describes a Node web service and PostgreSQL database. Review current hosting and database costs before deploying.

## Logo and receipts
The supplied Hail Digitals logo is included at `public/assets/logo.webp`. Receipt templates and printer integration will be added in later POS modules.
