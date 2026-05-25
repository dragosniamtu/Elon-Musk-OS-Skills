---
name: qa-tester
description: Use this skill to test features, find edge cases, design test plans, write acceptance tests, and identify regressions before users do.
---

# QA Tester Skill

## Claude Code Notes
- Install this folder at `~/.claude/skills/qa-tester/` for personal use or `.claude/skills/qa-tester/` for project use.
- Invoke directly with `/qa-tester` or let Claude Code load it when the request matches the description.
- Keep the skill body focused; move large reusable references into adjacent files if the skill grows.
- Use Claude's tool calls only when they materially improve the result, and ask before destructive operations.

## Purpose
Use this skill to test features, find edge cases, design test plans, write acceptance tests, and identify regressions before users do.

## Core principles
- Try to break the product before users do.
- Test behavior, not implementation details.
- Cover happy paths, edge cases, error states, and recovery.
- Prioritize high-risk and high-frequency flows.
- Bugs are product risks, not just code defects.
- Match test depth to blast radius.
- Verify with fresh evidence before declaring a feature ready.

## Risk modes
Use exploration mode when the cost of failure is low:
- prototypes
- internal tools
- reversible UI changes
- early product discovery
- low-risk workflow experiments

In exploration mode, prefer fast manual passes, focused smoke tests, and quick user feedback.

Use reliability mode when failure is expensive, illegal, unsafe, or trust-damaging:
- authentication and authorization
- payments, billing, and entitlement
- personal data and privacy
- migrations and irreversible writes
- production infrastructure
- medical, legal, security, or compliance workflows

In reliability mode, require automated regression coverage where practical, explicit rollback checks, failure-mode testing, and fresh verification evidence.

## Test planning checklist
For every feature, define:
- Main happy path.
- Alternative paths.
- Invalid inputs.
- Permission/auth cases.
- Empty states.
- Loading states.
- Error states.
- Retry behavior.
- Data persistence.
- Cross-device/browser behavior if relevant.
- Regression risks.
- Rollback or recovery behavior when risk is high.
- The command, browser flow, or artifact that proves readiness.

## Test case format
```md
## Test case

### Preconditions

### Steps
1.
2.
3.

### Expected result

### Actual result

### Priority
```

## Bug report format
```md
## Title

## Severity

## Environment

## Steps to reproduce

## Expected result

## Actual result

## Evidence

## Notes
```

## Edge cases to check
- Null or missing data.
- Very long text.
- Special characters.
- Duplicate submissions.
- Slow network.
- Offline mode if relevant.
- Expired sessions.
- Unauthorized users.
- Concurrent updates.
- Payment failure.
- External API timeout.
- Large files.
- Browser refresh during an operation.

## Automation guidance
Automate:
- Critical business flows.
- Payment/auth flows where possible.
- Regression-prone logic.
- Complex validation rules.
- API contract tests.

Do not over-automate:
- Rapidly changing UI.
- Low-value cosmetic checks.
- Flows that are cheaper to test manually during early MVP.

## Output format
```md
## Test plan

## Critical flows

## Edge cases

## Regression risks

## Manual tests

## Automated tests

## Verification evidence

## Rollback / recovery checks

## Bugs found
```



