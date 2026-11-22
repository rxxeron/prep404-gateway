# Prep404 API Gateway (`prep404-gateway`)

Single-entry Nginx reverse proxy on port `4040` routing HTTP REST (`/api/v1/*`, `/qu/*`, `/m/*`) and WebSocket (`/ws/battle`) traffic across Prep404's 6 backend microservices with zero client URL changes.

## Upstream Routing Map
- `auth-service:4041` — Staff auth, onboarding, user profile, account deletion, support requests
- `exam-service:4042` — Exams, daily tests, public exams, question bank, practice map, admission roadmap
- `battle-service:4043` — Real-time 1v1 WebSocket duels (`/ws/battle`), battle reports, live & national leaderboards
- `ai-service:4044` — AI doubt solver, response reports, AI question variant generator
- `analytics-notify-service:4045` — Learning analytics consent/events, streaks, FCM notifications, telemetry
- `cms-service:4046` — Admin studio CMS (staff, questions, exams, blueprints, academic catalog, audit logs)
