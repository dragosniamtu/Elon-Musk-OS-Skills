# Elon Musk OS Skills

Cross-platform AI skill pack for first-principles startup, product, engineering, architecture, UX, growth, sales, support, QA, security, and founder strategy work.

This pack is inspired by publicly discussed Elon Musk engineering principles, but it is not a personality imitation pack. The useful operating system is: question requirements, delete before optimizing, simplify before accelerating, validate against reality, and automate last.

![I know first principles](neo-first-principles.gif)

## Repository Layout

```text
source/
  elon/
    <skill-id>.md              Canonical skill source

platforms/
  codex/
    skills/Elon/<skill-id>/    Codex/OpenAI skill export
  claude/
    .claude/skills/<skill-id>/ Native Claude Code skill export
  gemini/
    .gemini/GEMINI.md          Gemini CLI lightweight router
    .gemini/commands/elon/     Gemini CLI custom commands
    gems/                      Gemini Apps Gem instruction files
  grok/
    workspaces/                Grok workspace instruction files
```

## Skill Inventory

- `elon-musk-first-principles` - first-principles review for engineering, product, architecture, cost, and execution decisions.
- `startup-team` - router for multi-discipline startup work.
- `product-manager` - product shaping, MVP scoping, prioritization, and requirements.
- `software-engineer` - pragmatic implementation, refactoring, and code review guidance.
- `architect` - architecture, API, database, async, and scaling decisions.
- `ux-designer` - flows, screens, onboarding, forms, dashboards, and conversion UX.
- `growth-marketer` - positioning, landing pages, launch plans, channels, and growth experiments.
- `sales` - discovery, outreach, demos, pricing, objections, and follow-up.
- `customer-support` - support replies, triage, feedback classification, and bug report shaping.
- `qa-tester` - test plans, edge cases, regressions, manual tests, and automation guidance.
- `security-reviewer` - auth, privacy, payments, uploads, APIs, and risk review.
- `startup-founder` - strategy, focus, monetization, MVP scope, and whether a thing is worth building.

## Install

### Codex

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.codex\skills\Elon" | Out-Null
Copy-Item -Recurse -Force ".\platforms\codex\skills\Elon\*" "$env:USERPROFILE\.codex\skills\Elon"
```

### Claude Code

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills" | Out-Null
Copy-Item -Recurse -Force ".\platforms\claude\.claude\skills\*" "$env:USERPROFILE\.claude\skills"
```

Claude Code can also use project-local skills by copying the same folders into `.claude/skills/` inside a project.

### Gemini CLI

For a project-local install:

```powershell
New-Item -ItemType Directory -Force ".\.gemini" | Out-Null
Copy-Item -Recurse -Force ".\platforms\gemini\.gemini\*" ".\.gemini"
```

Then invoke commands such as:

```text
/elon:product-manager
/elon:software-engineer
/elon:startup-team
```

### Gemini Apps Gems

Use the files in `platforms/gemini/gems/` as custom Gem instructions. Optionally upload the matching `source/elon/<skill-id>.md` file as Gem knowledge.

### Grok

xAI's public Grok docs expose workspaces rather than a native local `SKILL.md` package format. Use `platforms/grok/workspaces/<skill-id>.md` as workspace custom instructions or upload it as a workspace knowledge file.

## Schema

- Human-readable schema: `SKILL_SCHEMA.md`
- Machine-readable schema: `skills.schema.json`

## Regenerate Platform Exports

After editing canonical files in `source/elon/`, rebuild the platform folders with:

```powershell
.\tools\export-platforms.ps1
```
