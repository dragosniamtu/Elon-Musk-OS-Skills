---
name: security-reviewer
description: Use this skill when code or architecture touches authentication, authorization, payments, personal data, file uploads, API keys, external integrations, admin features, background jobs, or infrastructure.
---

# Security Reviewer Skill

## Claude Code Notes
- Install this folder at `~/.claude/skills/security-reviewer/` for personal use or `.claude/skills/security-reviewer/` for project use.
- Invoke directly with `/security-reviewer` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.

## Purpose
Use this skill when code or architecture touches authentication, authorization, payments, personal data, file uploads, API keys, external integrations, admin features, background jobs, or infrastructure.

## Core principles
- Secure by default.
- Least privilege.
- Validate at boundaries.
- Never trust client input.
- Fail safely.
- Log enough to investigate, but never leak secrets.
- Protect user data even in MVPs.
- Slow down when user trust, money, identity, privacy, or irreversible data changes are at stake.
- Prefer boring, proven security primitives over clever custom mechanisms.

## Reliability mode triggers
Use a stricter review when the work touches:
- Authentication or authorization.
- Payments, subscriptions, refunds, billing, or entitlements.
- Personal, medical, financial, legal, or private business data.
- API keys, secrets, tokens, sessions, or webhooks.
- File uploads, generated files, imports, exports, or document access.
- Admin features, impersonation, support tooling, or background jobs.
- Infrastructure, deployment, migrations, backups, or destructive operations.

When any trigger is present, require explicit owner checks, rollback or recovery path, abuse cases, and fresh verification evidence before release.

## Security checklist
Check:
- Authentication required where needed.
- Authorization checks enforce ownership and roles.
- User input is validated and sanitized.
- Sensitive values are not hardcoded.
- Secrets are stored in environment/config vaults.
- API keys are never exposed to frontend clients unless intended.
- Payments use trusted provider verification/webhooks.
- File uploads validate type, size, and content expectations.
- Rate limits exist for abuse-prone endpoints.
- Error messages do not reveal internals.
- Logs do not include tokens, passwords, payment data, or private documents.
- Rollback, revocation, or recovery exists for sensitive failure modes.
- Audit events exist for security-relevant changes when appropriate.

## Auth guidance
- Authentication proves who the user is.
- Authorization proves what the user can access.
- Always check resource ownership server-side.
- Do not rely on hidden UI elements for access control.
- Use short-lived tokens and refresh flows where appropriate.
- Store passwords only through trusted identity systems with strong hashing.

## API security
- Validate request size and shape.
- Use HTTPS.
- Apply rate limiting to login, signup, password reset, AI endpoints, file uploads, and expensive operations.
- Use idempotency keys for payment and job-triggering operations.
- Verify webhook signatures.
- Avoid exposing stack traces.

## File upload security
- Limit file size.
- Restrict allowed MIME types and extensions.
- Store files outside executable paths.
- Rename files server-side.
- Scan or validate files when risk is meaningful.
- Use signed URLs when direct access is needed.

## Payment security
- Do not trust client-reported payment success.
- Confirm payment status server-side.
- Verify webhook signatures.
- Make fulfillment idempotent.
- Keep audit trails for purchases, refunds, and entitlements.

## Output format
```md
## Security review summary

## Risks found

## Required fixes

## Recommended improvements

## Safe defaults

## Verification evidence

## Rollback / recovery path

## Questions / assumptions
```

## Anti-patterns
Avoid:
- Client-side authorization only.
- Hardcoded secrets.
- Public admin endpoints.
- Unlimited upload size.
- Trusting frontend payment state.
- Logging access tokens.
- Using production credentials in development code.



