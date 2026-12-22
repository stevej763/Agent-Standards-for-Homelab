---
name: add-auth
description: Add or change sign-in, sessions, passwords or CSRF in an app the standard way. Use when building, reviewing or fixing authentication, login, logout, sessions, password changes, sign-up or rate limiting of sign-ins.
---

# Add or change sign-in

Reference implementations: Folio (`~/dev/finance/folio`, Spring Security) and TrackIt
(`~/dev/trackit`). Budget (`~/dev/finance/budget`) is the same model on Fastify. Copy, don't
reinvent: read the matching one before writing anything.

## Sign-in model
- Username + password, server-side session in an HttpOnly, SameSite=Lax cookie (`Secure` behind
  HTTPS only). Sessions stored in the database so restarts don't sign people out.
- First run: `APP_USERNAME` + `APP_DEFAULT_PASSWORD` from env. A session signed in with the default
  password gets 403 everywhere except "choose a password". The password can only be changed with
  the current one. Changing it ends every other session.
- Every API route requires a session. Public routes are an explicit allow-list (health, `me`,
  options, login, logout) and a test checks every registered route against it.
- `GET /api/auth/me` returns 401 when anonymous; the UI calls it on boot and shows its own login
  page. No server redirects for API calls.
- Sign-up is off unless the app needs it (`*_ALLOW_SIGNUP`).

## Implementation rules
- Hash passwords with bcrypt (Spring) or scrypt (`node:crypto`); hash session tokens (SHA-256)
  before storing. Compare secrets in constant time. Never roll your own crypto beyond this.
- CSRF: Spring's SPA recipe (readable `XSRF-TOKEN` cookie echoed as `X-XSRF-TOKEN`), or a
  same-origin check on Node. Changing requests use JSON bodies.
- Throttle, don't lock out: failed sign-ins per username (5 / 15 min) and per address (20 / 15 min),
  in memory. nginx overwrites `X-Forwarded-For` with `$remote_addr`.

## Check before calling it done
- Tests cover: anonymous 401, wrong password, throttling (with an injected clock), the
  default-password lock, password change ending other sessions, and the route allow-list.
- Sign in and out by hand against a throwaway instance.
