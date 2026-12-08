# Project memory

## Product intent & audience

- "Learn and Earn AI" (v8): educational platform teaching programming (JavaScript, Python, Java, custom "Versa" language) via lessons, videos, playgrounds, projects, and an AI tutor "Wamia" — targeting beginners; some content in Bengali (Wamia fallback replies).
- User workflow: audit-before-change; step-by-step fixes; explicit approval before changes; no deletions; no external service without justification.

## Brand personality & voice

- Dark theme, friendly and honest tone; unfinished features labeled truthfully.
- Wamia AI tutor persona with a safe system prompt.

## Visual design & UX direction

- 17 pages, consistent dark theme, responsive layout with mobile menu, search filtering, quizzes.
- Shared assets: `public/assets/app.js`, `versa.js`, `settings.js`; nav inconsistent across pages (some miss Videos / Visual Blocks links).
- Visual Blocks generates Versa code from blocks (no execution).
- Preserve existing structure/design exactly; backend swaps must not change forms' look and feel.

## Decisions, constraints & rationale

- Architecture: static frontend + custom Node backend (`server/server.js`); `server/data/database.json` generated at runtime (never existed in workspace — no accounts to migrate; scrypt import issue moot). Local copy on user's machine may exist but was never shared.
- **Migration to Supabase (Bolt Database) in progress. Step 1 COMPLETE:**
  - Three tables created (lesson progress, Versa saves, Project Studio checklists) with row-level security — owner-only access; signed-out role privileges revoked.
  - Built-in account service is now the identity layer for signup/login/recovery.
  - Login/signup/reset pages switched over, same look and feel: duplicate-email and rate-limit friendly messages; recovery uses real email via platform mail service (no SMTP needed); old "paste token from terminal" flow removed.
  - Header across all pages shows "Log out" when signed in (via shared script).
  - Extraction pattern reused: extracted app promoted to workspace root so preview serves it; originals untouched in zip and `audit-src`.
  - Old Node `server.js`, zip, and audit copies kept intact for rollback; Version History as safety net.
- Old security posture (CSP, clickjacking protection, path-traversal checks); known gaps: no rate limiting, no CSRF tokens, no account deletion.
- Versa interpreter safety limits (1,000 steps, repeat max 100); code saves via localStorage only (sync to new tables pending).
- **Next step (step 2): sync lesson checkmarks and Versa saves into the new Supabase tables** — awaiting user go-ahead.
- Remaining later steps: Wamia live mode, videos, Python/Java execution.

## Open questions & assumptions

- Signup/login not manually click-tested yet — user should test sign up → log out → log back in.
- Data sync (lesson progress, Versa saves) into new tables pending; currently localStorage only.
- Wamia live mode needs `WAMIA_API_KEY`, `WAMIA_API_URL`, `WAMIA_MODEL`; canned fallbacks; no memory, streaming, or usage limits.
- Videos and learning roadmap are placeholders; real video source undecided.