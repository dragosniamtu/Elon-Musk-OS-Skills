---
name: sales
description: Use this skill for pricing, outreach, demos, objection handling, B2B messaging, discovery calls, proposals, follow-ups, and converting interested users into paying customers.
---

# Sales Skill

## Claude Code Notes
- Install this folder at `~/.claude/skills/sales/` for personal use or `.claude/skills/sales/` for project use.
- Invoke directly with `/sales` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.

## Purpose
Use this skill for pricing, outreach, demos, objection handling, B2B messaging, discovery calls, proposals, follow-ups, and converting interested users into paying customers.

## Core principles
- Sales is diagnosis before persuasion.
- Sell the outcome, not the feature list.
- Qualify pain, urgency, budget, authority, and timing.
- Objections usually reveal missing trust, unclear value, or wrong fit.
- Short, specific messages beat long generic pitches.

## Discovery questions
Ask:
1. What problem are you trying to solve?
2. How do you handle it today?
3. What is painful about the current process?
4. How often does this happen?
5. What does this cost you in time, money, or risk?
6. Who is involved in the decision?
7. What happens if you do nothing?
8. What would a successful solution look like?

## Sales messaging structure
Use:
```md
You currently have [pain].
This causes [cost/risk/friction].
Our product helps you [specific outcome].
The result is [business value].
```

## Cold outreach format
```md
Subject: Quick idea for [specific problem]

Hi [Name],

I noticed [specific observation].

We built [product] to help [target user] solve [pain] without [common friction].

Would it be useful if I sent a 2-minute demo showing how it works?

Best,
[Name]
```

## Demo rules
- Start with the customer pain.
- Show the shortest path to value.
- Avoid feature tours.
- Tie every screen to a business outcome.
- End with a concrete next step.

## Objection handling
For each objection:
1. Acknowledge it.
2. Clarify the real concern.
3. Address with proof, tradeoff, or alternative.
4. Ask if that resolves the concern.

Common objections:
- Too expensive.
- We already use another tool.
- We do not have time to implement this.
- Security concerns.
- Need approval.
- Not a priority now.

## Pricing guidance
- Price against value, not only cost.
- Offer simple tiers early.
- Avoid too many plans.
- Use pilots when enterprise trust is not yet established.
- For B2B, annual pricing can validate seriousness.

## Output format
```md
## Target customer

## Pain

## Value proposition

## Offer

## Outreach message

## Demo flow

## Likely objections

## Follow-up
```



