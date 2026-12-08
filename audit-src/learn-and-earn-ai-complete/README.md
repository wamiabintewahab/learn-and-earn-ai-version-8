# Learn and Earn AI

An English-language programming-learning platform starter with courses, a browser JavaScript playground, a first Versa interpreter prototype, a visual block-to-code generator, a searchable library, project pages, Wamia's offline helper mode, and a Node.js server.

## Run locally

Requirements: Node.js 18 or newer.

1. Extract the ZIP.
2. Open a terminal in `learn-and-earn-ai-complete`.
3. Run `npm start`.
4. Open `http://localhost:3000`.

Do not open the HTML files directly; the application uses the Node server for API routes.

## Implemented in this build

- English interface and navigation.
- Responsive dark interface with a refreshed violet/cyan/mint/pink visual theme.
- Learning paths for web fundamentals, HTML, CSS, JavaScript, Python and Java.
- Browser JavaScript playground using a sandboxed iframe.
- Versa language prototype supporting `let`, `print`, arithmetic/string concatenation, comments, and bounded `repeat` blocks.
- Visual block-to-Versa-code generator (generates code; it is not a full drag-and-drop visual runtime yet).
- Local course progress checkmarks and local Versa code saving.
- Accessibility preferences for larger text and high contrast; keyboard focus styles and reduced-motion support.
- Local data export for browser-stored progress.
- Existing Node server account endpoints and Wamia local helper mode.

## Important feature boundaries

This build is not yet a production-ready multi-user learning service. Do not present the following as complete:

- Account signup/login in the current server is a basic single-server starter, not production-grade authentication. It does not include email verification, social login, robust rate limiting, CSRF protection, or a managed database.
- Password recovery email requires SMTP configuration. Without it, local development prints a one-time token to the server terminal. Do not expose that development flow publicly.
- Learning progress and Versa code are currently saved in the user's browser, not synchronized across accounts/devices.
- The browser playground executes JavaScript only. Python and Java lessons are present, but Python/Java execution needs an isolated remote runner. Do not run arbitrary public code in the Node web server.
- Versa is an early interpreter prototype, not a complete general-purpose language. Its grammar, parser diagnostics, type system, functions, modules, standard library, and test suite still need development.
- The visual page currently generates Versa source from selectable blocks; it is not yet a full Scratch-style drag-and-drop editor.
- Accessibility controls are a starting set, not a complete accessibility audit or certification.
- Wamia stays in local helper mode unless a provider is configured. No paid AI API is required for the default build.

## Free hosting considerations

A free static host cannot run this Node server. A free Node hosting tier may sleep, limit storage, or change its terms. GitHub Pages alone cannot host the API, accounts, email sending, or code execution. Before accepting public users, move authentication and data to a maintained auth provider and managed database, configure email verification and recovery with an email provider, and use a separate isolated execution service for Python/Java. Check current free-tier limits before choosing a host; never assume permanent free service or persistent storage.

## Secrets

Never commit passwords, SMTP credentials, OAuth secrets, API keys, session databases, or `.env` files. Configure secrets only in the hosting provider's private environment settings.
