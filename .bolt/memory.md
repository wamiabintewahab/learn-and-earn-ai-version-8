# Project memory

## Product intent & audience

- "Learn and Earn AI" (v8): educational platform teaching programming (JavaScript, Python, Java, custom "Versa" language) via lessons, videos, playgrounds, projects, and an AI tutor "Wamia" — targeting beginners; some content in Bengali (Wamia fallback replies).
- User workflow: audit-before-change; step-by-step fixes of incomplete features; explicit approval required before any change; no deletions; no external service without justification.

## Brand personality & voice

- Dark theme, friendly and honest tone; demos/unfinished features labeled truthfully ("Video source not connected", "Python/Java not executable here").
- Wamia AI tutor persona with a safe system prompt.

## Visual design & UX direction

- 17 pages, consistent dark theme, responsive layout with mobile menu, search filtering, quizzes.
- Shared frontend assets: `public/assets/app.js`, `versa.js`, `settings.js`; nav exists across all pages but inconsistent (some pages miss Videos / Visual Blocks links).
- Visual Blocks generates Versa code from selectable blocks (generation only, no execution).
- Design principle from user: preserve existing structure/design exactly; backend swaps must not change forms' look and feel.

## Decisions, constraints & rationale

- Architecture: static frontend + custom Node backend (`server/server.js`); data in `server/data/database.json` (generated at runtime on first signup).
- Auth was hand-built: scrypt+salt hashing, hashed session tokens in HttpOnly cookies (7-day expiry), single-use reset tokens.
- Versa interpreter safety limits (1,000 steps, repeat max 100); code saved to localStorage only.
- Old security posture: CSP, clickjacking protection, path-traversal checks; known gaps: no rate limiting, no CSRF tokens, no account deletion.
- Audit delivered (source extracted to `audit-src`, originals untouched).
- **Approved migration path: JSON storage + hand-built auth → Supabase (Bolt Database, already connected). Free plan sufficient (50k MAU, 500 MB).**
- Migration plan: Supabase Auth replaces custom endpoints (same forms); row-level security on all tables; new tables for per-user lesson progress, Versa saves, Project Studio checklists; Node `server.js` kept intact for rollback, nothing deleted.
- **Resolved: `database.json` does not exist in the workspace** — it's generated at runtime and was never uploaded. Treat as fresh start: no accounts to migrate, no password import needed (scrypt vs bcrypt issue moot). Caveat: a local copy on the user's machine was never shared.
- Planned file changes: login/signup/reset pages, `app.js`, `versa.js`, `settings.js/html`, `learn.html`, `projects.html` + new DB migration and frontend config file. All other files unchanged.
- Rollback: dated backup of `database.json`, original zip untouched, DB changes additive only, Version History as safety net.
- Next proposed steps: step 1 create DB tables with security rules, step 2 switch login/signup/reset to Supabase Auth — awaiting user go-ahead.
- Remaining later steps (separate): Wamia live mode, videos, Python/Java execution.

## Open questions & assumptions

- Confirming user go-ahead for step 1 (DB tables) and step 2 (auth swap).
- Migration scoped to accounts/sessions/progress/projects; Wamia, videos, Python/Java runners deferred to later steps.
- Wamia live mode needs `WAMIA_API_KEY`, `WAMIA_API_URL`, `WAMIA_MODEL`; currently canned fallbacks; no conversation memory, streaming, or usage limits.
- Password-reset emails need SMTP config; dev mode prints reset tokens to terminal (never public).
- Videos and learning roadmap are placeholders; real video source undecided.