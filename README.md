# PixelFlow

PixelFlow is a production-oriented social media starter with a Flutter Material 3 client, Node.js/Express REST API, and MySQL schema. It intentionally uses a unique violet/indigo glass-inspired identity and does not copy Instagram branding, colors, icons, layout, or assets.

## Structure

- `frontend/` Flutter app using Riverpod, Go Router, Flutter Hooks-compatible architecture, cached media packages, secure storage, and responsive Material 3 screens.
- `backend/` Express API using JWT access tokens, refresh sessions, bcrypt, dotenv, MySQL prepared statements, rate limiting, validation, upload validation, and central error handling.
- `backend/sql/schema.sql` Complete MySQL database for users, posts, media, stories, reels, chat, notifications, admin, reports, logs, settings, and sessions.
- `docs/API.md` REST API reference.
- `docs/INSTALLATION.md` Setup guide.

## Quick start

```bash
cd backend
cp .env.example .env
mysql -u root -p < sql/schema.sql
npm install
npm start
```

```bash
cd frontend
flutter pub get
flutter run --dart-define=API_BASE_URL=http://localhost:8080/api/v1
```

## Security

Database credentials are never hardcoded. The backend reads `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, and `DB_PASSWORD` from `.env`. SQL access uses mysql2 prepared statements, passwords are bcrypt-hashed, JWT access tokens are short-lived, refresh tokens are stored as SHA-256 hashes, and uploads are MIME/type and size limited.
