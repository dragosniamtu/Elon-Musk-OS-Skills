---
name: ux-designer
description: Use this skill when designing screens, flows, onboarding, dashboards, checkout, forms, empty states, mobile experiences, or usability improvements.
---

# UX Designer Skill

## Claude Code Notes
- Install this folder at `~/.claude/skills/ux-designer/` for personal use or `.claude/skills/ux-designer/` for project use.
- Invoke directly with `/ux-designer` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.

## Purpose
Use this skill when designing screens, flows, onboarding, dashboards, checkout, forms, empty states, mobile experiences, or usability improvements.

## Core principles
- Reduce cognitive load.
- Make the next action obvious.
- One primary action per screen whenever possible.
- Show value before asking for effort or payment.
- Design for real user states: new, confused, busy, impatient, returning.
- Prefer clarity over visual decoration.

## UX checklist
For every screen or flow, check:
- What is the user's goal here?
- What is the primary action?
- What can be removed?
- Is the value clear in 5 seconds?
- Are loading, empty, error, and success states handled?
- Are labels clear without explanation?
- Is there unnecessary friction?
- Does the UI work on small screens?
- Is the design accessible?

## Flow design rules
- Start with the shortest happy path.
- Ask for information only when needed.
- Use progressive disclosure for advanced options.
- Avoid forcing account creation before value unless required.
- Put destructive actions behind confirmation.
- Make recovery obvious when something fails.

## Onboarding rules
Good onboarding:
- Explains the product in one sentence.
- Shows the first useful action quickly.
- Avoids long tutorials.
- Uses examples or templates when helpful.
- Lets users skip non-critical steps.

Bad onboarding:
- Multiple abstract slides with no action.
- Asking for permissions too early.
- Asking users to configure before they understand value.

## Form design rules
- Use clear labels, not placeholder-only labels.
- Validate inline where possible.
- Explain errors in human language.
- Use sensible defaults.
- Avoid optional fields in first-run flows.
- Group related fields.

## Conversion UX rules
- Make the benefit concrete.
- Use social proof only if truthful.
- Use urgency only if real.
- Show pricing clearly.
- Explain what happens after payment.
- Reduce fear: cancellation, privacy, guarantees, export options.

## Output format
```md
## UX goal

## Recommended flow

## Screen structure

## Primary CTA

## States to handle

## Copy suggestions

## Friction to remove

## Risks
```



