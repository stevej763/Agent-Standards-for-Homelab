# Security floor

Applies to every app. When building or changing sign-in, sessions or CSRF, use the `add-auth`
skill: it holds the standard sign-in model and the reference implementations.

- Apps with a server and any user data have sign-in (the `add-auth` model). No other auth
  schemes (JWT, API keys for the UI, PINs) without a documented exception.
- Validate every input at the boundary (Spring validation / zod / pydantic). Another user's id
  returns 404, not 403. Credentials go in headers or bodies, never URLs.
- nginx sends security headers (CSP `default-src 'self'`, `X-Content-Type-Options`,
  `Referrer-Policy`, `frame-ancestors 'none'`), repeated in every `location` that adds a header.
- Third-party API keys are optional where possible: with none set, the app still works and says
  what's missing.
