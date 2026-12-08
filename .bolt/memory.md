# Project memory

## Product intent & audience

- "Learn and Earn AI" (v8): an educational platform teaching programming (JavaScript, Python, Java, a custom "Versa" language) via lessons, videos, playgrounds, projects, and an AI tutor "Wamia" — targeting beginners; some content is in Bengali (Wamia fallback replies).
- User priorities: preserve existing structure/design; audit-before-change workflow; no deletion, redesign, or deployment without approval.

## Brand personality & voice

- Dark theme, friendly and honest tone; the project deliberately labels demos/unfinished features truthfully ("Video source not connected", "Python/Java not executable here").
- Wamia AI tutor persona with a safe system prompt.

## Visual design & UX direction

- 17 pages, consistent dark theme, responsive layout with mobile menu, search filtering, quizzes.
- Shared frontend assets: `public/assets/app.js`, `versa.js`, `settings.js`; nav exists across all HTML pages but is inconsistent (some pages miss Videos / Visual Blocks links).
- Visual Blocks tool generates Versa code from selectable blocks (generation only, no execution).

## Decisions, constraints & rationale

- Architecture: static frontend + custom Node backend (`server/server.js`); all data in `server/data/database.json` (JSON file, no real DB).
- Auth is hand-built: scrypt+salt password hashing, hashed session tokens in HttpOnly cookies (7-day expiry), expiring single-use reset tokens with session invalidation.
- Versa interpreter has safety limits (1,000 steps max, repeat max 100); code saved to localStorage only.
- Security posture: CSP, clickjacking protection, nosniff, path-traversal checks, request size limits; known gaps: no rate limiting, no CSRF tokens, no account deletion, CSP allows inline scripts.
- User constraint: nothing may be changed/deployed before audit report approval; audit delivered (extracted to `audit-src`, originals untouched).
- A Supabase project is already connected to the workspace — identified as preferred replacement for JSON storage and hand-built auth.

## Open questions & assumptions

- Which fix to prioritize first; proposed starting point: migrate accounts + progress to Supabase.
- Python/Java execution requires a separate isolated runner service (not yet chosen).
- Wamia needs `WAMIA_API_KEY`, `WAMIA_API_URL`, `WAMIA_MODEL` server settings to go live; currently canned fallback replies; no conversation memory, streaming, or usage limits.
- Password-reset emails need SMTP config; dev mode prints reset tokens to terminal (must never be public).
- Videos and the learning roadmap are placeholders; real video source undecided.
- Progress/projects saved only in localStorage (not synced to accounts); Project Studio checklists not saved at all.