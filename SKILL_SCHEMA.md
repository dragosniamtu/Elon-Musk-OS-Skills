# Elon Musk OS Skill Schema

## Pack

- Pack id: `elon-musk-os`
- Schema version: `2`
- Canonical source root: `source/elon`
- Platform export root: `platforms`
- Source notes read from: `D:\SKills`

## Design

The pack has one canonical source set and four platform exports.

- Source: one Markdown file per skill in `source/elon/<skill-id>.md`.
- Codex: native `SKILL.md` folders with `agents/openai.yaml` metadata.
- Claude: native Claude Code `.claude/skills/<skill-id>/SKILL.md` folders.
- Gemini: Gemini CLI `GEMINI.md` plus TOML custom commands, and separate Gemini Apps Gem instruction files.
- Grok: workspace-ready instruction files, because public xAI docs describe workspaces rather than a local skill package format.

## Canonical Skill Types

- Core: `elon-musk-first-principles`
- Router: `startup-team`
- Roles: product, engineering, architecture, UX, growth, sales, support, QA, security, founder strategy

## Platform Layouts

| Platform | Root | Native shape |
| --- | --- | --- |
| Codex | `platforms/codex/skills/Elon/<skill-id>/` | `SKILL.md` plus `agents/openai.yaml` |
| Claude Code | `platforms/claude/.claude/skills/<skill-id>/` | `SKILL.md` with YAML frontmatter |
| Gemini CLI | `platforms/gemini/.gemini/` | `GEMINI.md` plus `commands/elon/<skill-id>.toml` |
| Gemini Apps | `platforms/gemini/gems/` | Copyable Gem instruction Markdown |
| Grok | `platforms/grok/workspaces/` | Workspace custom-instruction Markdown |

## Skill Inventory

| Skill id | Type | Use when |
| --- | --- | --- |
| `elon-musk-first-principles` | core | Challenging engineering, product, architecture, cost, or execution decisions from fundamentals. |
| `startup-team` | router | Routing startup work across product, engineering, growth, sales, support, security, UX, QA, and architecture. |
| `product-manager` | role | Defining what to build, shaping MVPs, prioritizing features, and writing requirements. |
| `software-engineer` | role | Implementing, refactoring, debugging, or reviewing code. |
| `architect` | role | Making structural API, service, database, integration, scaling, or maintainability decisions. |
| `ux-designer` | role | Designing screens, flows, onboarding, dashboards, checkout, forms, and usability improvements. |
| `growth-marketer` | role | Planning acquisition, landing pages, SEO, marketplace copy, conversion, launch, and growth experiments. |
| `sales` | role | Handling pricing, outreach, demos, discovery calls, proposals, follow-ups, and objections. |
| `customer-support` | role | Responding to users, support tickets, FAQs, complaints, refunds, and feedback triage. |
| `qa-tester` | role | Creating test plans, finding edge cases, designing acceptance tests, and identifying regressions. |
| `security-reviewer` | role | Reviewing auth, authorization, payments, privacy, uploads, APIs, integrations, and admin risk. |
| `startup-founder` | role | Challenging strategy, focus, monetization, market choice, MVP scope, and opportunity cost. |

## Routing

For broad startup work, start with `startup-team`.

For high-stakes decisions, add `elon-musk-first-principles` before role execution.

For code changes, use `software-engineer`; add `architect` for structural decisions, `qa-tester` for test strategy, and `security-reviewer` when auth, money, privacy, admin features, uploads, or integrations are involved.

For go-to-market work, use `growth-marketer` for acquisition and positioning, `sales` for B2B conversion, and `customer-support` for post-sale feedback loops.
