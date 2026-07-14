# PixelFlow API

Base URL: `/api/v1`. All protected endpoints require `Authorization: Bearer <accessToken>`.

## Auth
- `POST /auth/register` creates a user and session.
- `POST /auth/login` returns access and refresh tokens.
- `POST /auth/refresh` rotates access credentials from a valid refresh token.
- `POST /auth/forgot-password` records a reset request for delivery integration.
- `POST /auth/verify-otp` validates OTP payload shape and returns verification status.

## User and profile
- `GET /me` returns the current profile.
- `PATCH /me` updates display name, bio, website, privacy, language, and theme.
- `POST /me/avatar` uploads a profile avatar.
- `POST /users/:id/follow` follows or requests to follow a user.

## Feed and posts
- `GET /feed?mode=recommended|trending|friends&limit=20&offset=0` returns paginated feed data.
- `POST /posts` uploads images/videos and creates a post.
- `GET /posts/:id`, `PATCH /posts/:id`, `DELETE /posts/:id` manage owned posts.
- `POST /posts/:id/like`, `POST /posts/:id/save` persist reactions.
- `GET /posts/:id/comments`, `POST /posts/:id/comments` manage comments.

## Stories, reels, search, chat, notifications, admin
- `POST /stories`, `GET /stories` manage 24-hour stories.
- `GET /reels` returns vertical video feed.
- `GET /search?q=` searches users, posts, and hashtags.
- `POST /chat/rooms`, `GET /chat/rooms`, `POST /chat/rooms/:id/messages`, `GET /chat/rooms/:id/messages` support messaging.
- `GET /notifications`, `POST /device-tokens` support realtime notification integrations.
- `POST /reports` files moderation reports.
- `GET /admin/dashboard` returns admin metrics.
