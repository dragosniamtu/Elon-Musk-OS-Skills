# Elon Musk OS Skills

Codex skill pack for first-principles startup, product, engineering, growth, sales, support, QA, UX, architecture, and security work.

The pack is inspired by publicly discussed Elon Musk engineering principles, but it is not a personality imitation pack. The useful part is the operating system: question requirements, delete before optimizing, simplify before accelerating, validate against reality, and automate last.

## Structure

```text
skills/
  Elon/
    elon-musk-first-principles/
    startup-team/
    product-manager/
    software-engineer/
    architect/
    ux-designer/
    growth-marketer/
    sales/
    customer-support/
    qa-tester/
    security-reviewer/
    startup-founder/
```

Each skill folder contains:

- `SKILL.md` - the actual Codex skill instructions.
- `agents/openai.yaml` - UI metadata for skill lists and default prompts.

## Skills

- `$elon-musk-first-principles` - skeptical first-principles review for engineering, product, architecture, cost, and execution decisions.
- `$startup-team` - router that decides which startup skills should be applied to a multi-discipline request.
- `$product-manager` - product shaping, MVP scoping, prioritization, and requirements.
- `$software-engineer` - pragmatic implementation, refactoring, and code review guidance.
- `$architect` - simple durable architecture, API, database, async, and scaling decisions.
- `$ux-designer` - flows, screens, onboarding, forms, dashboards, and conversion UX.
- `$growth-marketer` - positioning, landing pages, launch plans, channels, and growth experiments.
- `$sales` - discovery, outreach, demos, pricing, objections, and follow-up.
- `$customer-support` - support replies, triage, feedback classification, and bug report shaping.
- `$qa-tester` - test plans, edge cases, regressions, manual tests, and automation guidance.
- `$security-reviewer` - auth, privacy, payments, uploads, APIs, and risk review.
- `$startup-founder` - strategy, focus, monetization, MVP scope, and whether a thing is worth building.

## Install Locally

From this repository root:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.codex\skills\Elon" | Out-Null
Copy-Item -Recurse -Force ".\skills\Elon\*" "$env:USERPROFILE\.codex\skills\Elon"
```

Restart Codex after installing so the skill metadata is reloaded.

## Manifest

The repository schema lives in `skills.schema.json`.
The human-readable skill map lives in `SKILL_SCHEMA.md`.
