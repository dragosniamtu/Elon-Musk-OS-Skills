# Elon Musk OS Skill Schema

## Pack

- Pack id: `elon-musk-os`
- Namespace: `Elon`
- Source notes read from: `D:\SKills`
- Install target: `$env:USERPROFILE\.codex\skills\Elon`
- Schema version: `1`

## Design

The pack has one core operating-mode skill, one router skill, and ten role skills.

- Core: applies first-principles review and the engineering algorithm.
- Router: chooses which role skills should be used for multi-discipline startup work.
- Roles: provide focused playbooks for execution domains.

## Directory Schema

```text
skills/Elon/<skill-id>/
  SKILL.md
  agents/openai.yaml
```

## Skill Inventory

| Skill id | Type | Use when |
| --- | --- | --- |
| `elon-musk-first-principles` | core | Challenging engineering, product, architecture, cost, or execution decisions from fundamentals. |
| `startup-team` | router | Routing a startup request across product, engineering, growth, sales, support, security, UX, QA, and architecture. |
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

## Recommended Routing

For a broad startup request, start with `$startup-team`.

For a high-stakes decision, add `$elon-musk-first-principles` before role execution.

For code changes, use `$software-engineer`; add `$architect` for structural decisions, `$qa-tester` for test strategy, and `$security-reviewer` when auth, money, privacy, admin features, uploads, or external integrations are involved.

For go-to-market work, use `$growth-marketer` for acquisition and positioning, `$sales` for B2B conversion, and `$customer-support` for post-sale/user feedback loops.
