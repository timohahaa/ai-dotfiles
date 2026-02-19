---
name: dual-review
description: Cross-review protocol for implementation planning. Drafts a plan and sends it through iterative review by a subagent-reviewer before presenting to the user. Use when the user asks to plan with review, dual review, cross-review, or wants a critically reviewed implementation plan.
---

# Dual Review Protocol

Draft an implementation plan, send it for critical review to a separate subagent, iterate until approved (max 3 rounds), then present the final plan with review history.

## Step 1: Explore and Draft

1. Explore the relevant codebase thoroughly using SemanticSearch, Grep, Read, Glob
2. Draft a detailed implementation plan covering:
   - Files to create/modify with specific changes
   - Architecture decisions and rationale
   - Risks and trade-offs
   - Implementation order

## Step 2: First Review Round

Launch a Task subagent to review the plan:

- `subagent_type`: `plan-reviewer`
- `readonly`: `true`
- `description`: `Review implementation plan`

Use this prompt template (fill in the placeholders):

```
Review this implementation plan. Respond in your standard JSON format.

CODEBASE CONTEXT:
<relevant code structure, key files, dependencies, patterns>

THE PLAN:
<your drafted plan>
```

**Save the returned `agent_id`** — you will need it for follow-up rounds.

## Step 3: Process Review

Parse the JSON response from the reviewer.

**If verdict is APPROVED** → skip to Step 5.

**If verdict is NEEDS_REVISION:**

For each issue, choose one:
- **Accept**: modify the plan, describe what you changed and why
- **Reject**: explain specifically why the issue doesn't apply or why your approach is better

## Step 4: Follow-up Rounds (max 3 total)

Resume the reviewer subagent using `resume` with the saved `agent_id`.

Prompt for follow-up rounds:

```
I've addressed your review. Here are my responses:

<for each issue: ACCEPTED (what changed) or REJECTED (reasoning)>

UPDATED PLAN:
<full updated plan>

Review again. Same JSON format.
```

Repeat Steps 3-4 until APPROVED or 3 rounds exhausted.

**If no APPROVED after 3 rounds:**
- Present the plan with unresolved disagreements clearly marked
- Show the reviewer's position vs your position for each unresolved issue
- Let the user decide

## Step 5: Present Final Result

### Implementation Plan

Present the final agreed-upon plan.

### Review History

Present as a collapsible block:

```
<details>
<summary>Dual Review: {verdict} after {N} round(s) — {X} issues raised, {Y} accepted, {Z} rejected</summary>

### Round 1
**Reviewer verdict**: NEEDS_REVISION
**Issues**:
1. [critical] ... → ACCEPTED: ...
2. [major] ... → REJECTED: ...

### Round 2
**Reviewer verdict**: APPROVED
**Remaining suggestions**: ...

</details>
```

Then ask the user: **"Приступить к реализации?"**
