# Hail Digitals Integrated POS — Stage 1

This is the initial project foundation for Hail Digitals' combined printing and gaming POS.

## Included in Stage 1
- Responsive dashboard shell for Android, tablets and computers
- PWA manifest and service worker for caching the application shell
- Express server and health endpoint
- PostgreSQL starter schema
- Eight preconfigured gaming stations and the proposed five-minute rates
- Render deployment blueprint

## Important limitations
This is a starter foundation, not yet a live POS. Sales entry, authentication, timers, receipts, competition management, expense reports and reliable offline transaction synchronisation are future stages. Do not use it to record real customer transactions until those features and security controls are implemented and tested.

The service worker currently caches the app shell only. It does not yet save sales offline or synchronise transactions.

## Requirements
- Node.js 20 or newer
- PostgreSQL (for later database-backed stages)

## Run locally
1. Extract the ZIP file.
2. Open a terminal in the `hail_digitals_pos` folder.
3. Run `npm install`.
4. Copy `.env.example` to `.env` and adjust `DATABASE_URL` if PostgreSQL is installed.
5. Run `npm start`.
6. Open `http://localhost:3000`.

The Stage 1 dashboard can start without a database connection; database integration is added in a later stage.

## GitHub
Create a new repository named `hail_digitals_pos`. Upload the contents of this folder, not the ZIP file itself.

## Render
The included `render.yaml` describes a Node web service and PostgreSQL database. Review the database and hosting plan/cost before deploying. Never commit `.env` or passwords to GitHub.

## Logo and receipts
Place the approved Hail Digitals logo in `public/assets/` in a later branding step. Receipt templates and printer integration will be added in the POS modules.
