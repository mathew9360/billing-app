# Installation Guide

## Requirements
- Flutter stable with Dart 3.4+
- Node.js 20+
- MySQL 8+

## Database
Create a MySQL user, then import `backend/sql/schema.sql`.

## Backend
Copy `backend/.env.example` to `backend/.env`, set strong JWT secrets and database values, run `npm install`, then start the API.

## Frontend
Run `flutter pub get`, then run with `--dart-define=API_BASE_URL=http://localhost:8080/api/v1`.

## Production notes
Terminate HTTPS at a reverse proxy, store uploads in object storage, run migrations in CI, enable Firebase Cloud Messaging credentials, and schedule deletion of expired stories.
