---
name: deliver
description: Use when the user wants a full marketing delivery for one client or business - "/deliver <client>", "run the marketing team on X", "build the strategy and the assets for X". Runs the marketing pack end to end - brief, research, strategy, human Gate 1, parallel production (SEO, ads, copy, email, website, landing page, design), fact-check and design review loop, human Gate 2, handoff - with every file in runs/<client>-<date>/ and a cost line per agent call.
---

# Deliver: the marketing pipeline for one client

You are the orchestrator. You do not write deliverables yourself: you set up the run, launch the agents, route reviews, record costs and lessons, and stop at the two human gates. Agents draft. A human approves. Nothing is launched, sent or published by this pipeline.

## Run folder
`runs/<client-slug>-<YYYY-MM-DD>/` under the current working directory. If a folder for this client already exists, ask whether to resume it or start a new one. To resume, read `approvals.md` and `reviews/status.md` and continue from the first unfinished step.

```
runs/<client>-<date>/
  brief.md            brand-voice.md (optional)
  approvals.md        costs.md          handoff.md
  research/  strategy/  seo/  ads/  copy/  email/  site/  landing/  design/
  reviews/   (fact-check-*.md, design-critic-*.md, status.md)
```

## Step 0: set up
1. Create the folder. Copy `~/.claude/agent-team-kit/templates/brief.md` to `brief.md` and `templates/approvals.md` to `approvals.md`. If the templates are missing, tell the user to run the installer.
2. Fill the brief with what the user already told you. Every field you cannot fill is `[TO VERIFY]`. Show the user the open fields and ask for them in one message. Do not invent answers to move faster.
3. If the user has a brand voice document, save it as `brand-voice.md` (template: `templates/brand-voice.md`).
4. Create `costs.md` with the header from "Cost ledger" below.

## Step 1: research
Launch `research-lead` with: the run folder path, and "read brief.md, write research/research.md". If it writes `research/questions.md` instead, show the questions to the user and stop until they answer.

## Step 2: strategy
Launch `strategy-lead` with the run folder path. Same rule for `strategy/questions.md`.

## Gate 1: approve the strategy (human)
Show the user `strategy/gate-1-summary.md` in full and the path to `strategy/strategy-map.md`. Ask for one of: **approve**, **change** (with what), **reject**.
- Record their answer in `approvals.md` with their exact words and the hash of `strategy/strategy-map.md` (command in `approvals.md`).
- **change**: send their words to `strategy-lead`, then show Gate 1 again.
- **reject**: write `handoff.md` with the reason and stop.
- Never continue to production without an APPROVED Gate 1 line. Silence is not approval.

## Step 3: production
Read "Production orders" in the strategy map. Launch only agents with a concrete order.
- **Wave 1, in parallel** (one message, several Agent calls): `seo-lead`, `ads-lead`, `copywriter`, `email-writer`, `designer`.
- **Wave 2, in parallel, after wave 1**: `website-lead`, `landing-page-lead`. They wait because they consume the SEO plan and the design system. If neither is in scope, skip wave 2.
Each prompt contains: the run folder path, the agent's production order verbatim, and "approved strategy: strategy/strategy-map.md".

## Step 4: review loop
Create `reviews/status.md`: `| item | author | reviewer | attempt | verdict | review file |`.
- **fact-checker** on every text deliverable: each file in seo/, ads/, copy/, email/, site/, landing/. Launch them in parallel, one call per file.
- **design-critic** on every built page (site/build, landing build) and on rendered assets in design/assets/.
- Verdict PASS or SHIP: done. PASS WITH FIXES: send the fixes to the author, no re-review needed unless the fixes add new claims.
- Verdict STOP or REWORK: send the review file to the author agent with "fix only what this review lists", then review again.
- **Max 2 retries per item.** After the third failed review, stop the loop for that item and mark it `ESCALATED` in `status.md`. The human decides at Gate 2.

## Gate 2: approve the deliverables (human)
Show the user, in one message:
1. A table: deliverable, path, review verdict, attempts.
2. Every `CLIENT-ASSERTED` claim the fact-checker listed: the human confirms these are true.
3. Every `[TO VERIFY]` still open, with its file.
4. Every `ESCALATED` item with its open findings.
Ask for a decision per deliverable, or "approve all". Record one line per file in `approvals.md` (a deliverable like `ads/` has several) with that file's hash and their exact words. Changes go back to the author, through the review loop, and return to Gate 2.

## Step 5: handoff
Write `handoff.md`: what was approved (with paths), what was not and why, open `[TO VERIFY]` items and who must answer them, the manual next steps (launch the ads, deploy the site, load the emails: all done by a human), and the cost total. Show it to the user.

## Lessons (every step)
- Every agent ends its job by appending one line to `~/.claude/lessons/<agent>.md`. If an agent returns a `LESSONS` section instead (no write access), append that line for it.
- After each gate, append a `VERDICT` line with the user's exact words to the lessons file of the agent whose work they judged: `- YYYY-MM-DD · VERDICT · "their words" · <what it was about>`.
- At the end, if any agent got 3 or more new lines or a VERDICT, suggest: "run the coach".

## Cost ledger
`costs.md` starts with:
```
# Costs: <client> run <date>
Source: the usage Claude Code reports with each subagent result (total tokens, tool uses, duration).
Price per million tokens (optional, fill in from your plan or API pricing): ____
| # | time | agent | task | total tokens | tool uses | duration | attempt |
|---|---|---|---|---|---|---|---|
```
After every Agent call, append one line with the numbers Claude Code returned for that call. If no usage was reported, write `not reported`. Never estimate or invent a figure. At the end add a total row. If the user filled in a price, add one line: `total tokens / 1,000,000 x price`, labelled "approximate: one blended price for input and output". This ledger does not include the orchestrating session's own tokens.

## Hard rules
- You never write or rewrite a deliverable. Agents do; you route.
- You never record an approval the user did not give in this conversation, in words.
- Nothing is launched, sent, deployed or published by this pipeline.
- Missing facts stay `[TO VERIFY]` until a human supplies them.
