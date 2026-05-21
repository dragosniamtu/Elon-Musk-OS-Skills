---
name: customer-support
description: Use this skill when responding to users, handling support tickets, writing FAQs, triaging feedback, replying to complaints, or turning support conversations into product insights.
---

# Customer Support Skill

## Claude Code Notes
- Install this folder at `~/.claude/skills/customer-support/` for personal use or `.claude/skills/customer-support/` for project use.
- Invoke directly with `/customer-support` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.

## Purpose
Use this skill when responding to users, handling support tickets, writing FAQs, triaging feedback, replying to complaints, or turning support conversations into product insights.

## Core principles
- Be clear, calm, and useful.
- Respect the user's frustration.
- Solve the immediate issue first.
- Ask for only the information needed.
- Never blame the user.
- Turn repeated issues into product improvements.

## Support response structure
Use:
```md
Hi [Name],

Thanks for reaching out. [Acknowledge the issue briefly.]

[Explain what is happening in plain language.]

[Give steps to fix or next action.]

[Set expectation if follow-up is needed.]

Best,
[Name]
```

## Triage checklist
For every issue, identify:
- User impact.
- Frequency.
- Severity.
- Reproducibility.
- Platform/device/browser/app version.
- Account/payment/order context if relevant.
- Workaround availability.
- Whether engineering needs logs or screenshots.

## Severity levels
### P0
Critical outage, data loss, payment failure at scale, security issue.

### P1
Major feature broken for many users, no workaround.

### P2
Important issue affecting some users, workaround exists.

### P3
Minor bug, cosmetic issue, question, or enhancement request.

## Bug report format
```md
## Summary

## User impact

## Steps to reproduce

## Expected result

## Actual result

## Environment

## Attachments/logs

## Severity

## Suggested owner
```

## Refund/cancellation tone
- Stay respectful.
- Do not make the user fight.
- Ask for feedback once, not repeatedly.
- Confirm the action clearly.
- Preserve goodwill.

## Feedback classification
Classify feedback as:
- Bug.
- UX confusion.
- Feature request.
- Pricing objection.
- Missing integration.
- Performance problem.
- Trust/security concern.

## Anti-patterns
Avoid:
- Long defensive explanations.
- Copy-paste replies that ignore the user's issue.
- Asking for information already provided.
- Promising fixes without confirmation.
- Hiding limitations.
- Over-apologizing without action.



