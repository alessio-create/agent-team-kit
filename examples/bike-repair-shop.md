# Worked example: a bike repair shop

> **Fictional.** Spoke & Chain, the town of Millbrook, the owner Dana, every competitor, number and file below are made up to show the shape of a run. The token and duration figures are illustrative, not measured.

## The request

```
/deliver spoke-and-chain
A bike repair shop in Millbrook, two mechanics, same-day repairs, wants more bookings
from people within 10 km. Ad budget unknown. Site is old.
```

## The run folder at the end

```
runs/spoke-and-chain-2026-03-02/
  brief.md                      filled from the request, 6 fields [TO VERIFY]
  approvals.md                  every human decision, with hashes
  costs.md                      one line per agent call
  handoff.md                    what was approved and what happens next
  research/research.md
  strategy/strategy-map.md      strategy/gate-1-summary.md
  seo/seo-plan.md
  ads/ads-plan.md  ads/ad-copy.md  ads/creative-briefs.md
  copy/messaging.md  copy/launch-posts.md
  site/sitemap.md  site/page-copy.md
  design/design-system.md  design/assets/ADS-social-01-1x1.png ...
  reviews/status.md  reviews/fact-check-*.md  reviews/design-critic-*.md
```
No `email/` and no `landing/`: the strategy put email in phase 2 and the site's booking page is the destination, so those agents were not launched.

## Gate 1, as the owner sees it

```
Strategy for Spoke & Chain: what you are approving
Positioning: same-day bike repairs in Millbrook, booked in two taps, ready by closing time.
Phase 1 (months 1-2): local search listing -> booking page -> booking
                      search ads on "bike repair millbrook" -> booking page -> booking
Skipped: paid social (budget unknown, local intent is on search), video (no capacity)
Needs from you: 2 hours a week, 20 photos of real repairs, the monthly ad budget [TO VERIFY]
Decisions for you:
1. Monthly ad budget: low, medium or high plan
2. Can the booking page promise "ready today" for bookings before noon?
3. Do we show prices online?
```

Dana answered: "Go. Medium budget. Yes to ready today before noon, prices from the shop board."

```
| 2026-03-03 | 1 | strategy/strategy-map.md | APPROVED | 4be19a03c2d7 | Dana | "Go. Medium budget. Yes to ready today before noon, prices from the shop board." |
```
The orchestrator also wrote a VERDICT line to `~/.claude/lessons/strategy-lead.md`.

## The review loop

`reviews/status.md`:
```
| item | author | reviewer | attempt | verdict | review file |
|---|---|---|---|---|---|
| ads/ad-copy.md | ads-lead | fact-checker | 1 | STOP | fact-check-ad-copy-1.md |
| ads/ad-copy.md | ads-lead | fact-checker | 2 | PASS | fact-check-ad-copy-2.md |
| site/page-copy.md | website-lead | fact-checker | 1 | PASS WITH FIXES | fact-check-page-copy-1.md |
| copy/launch-posts.md | copywriter | fact-checker | 1 | PASS | fact-check-launch-posts-1.md |
| design/assets | designer | design-critic | 1 | SHIP | design-critic-assets-1.md |
```

Why the ad copy stopped the first time (from `fact-check-ad-copy-1.md`):
```
| C4 | "Rated 4.9 by 300 riders" | UNVERIFIABLE | listing shows 4.7 from 112 reviews (fetched 2026-03-04) | "Rated 4.7 from 112 reviews" |
STOP: C4.
```
The ads-lead fixed only that line; the second check passed.

## Gate 2, as the owner sees it

```
| Deliverable | Path | Review | Attempts |
| SEO plan | seo/seo-plan.md | PASS | 1 |
| Ads plan and copy | ads/ | PASS | 2 |
| Messaging and posts | copy/ | PASS | 1 |
| Site map and copy | site/ | PASS WITH FIXES (applied) | 1 |
| Design system and ad visuals | design/ | SHIP | 1 |

Confirm these client claims: "open since 2014", "two certified mechanics".
Still open: [TO VERIFY: real testimonial with permission] in site/page-copy.md, home proof section.
```
Dana approved everything and added: "I'll ask two regulars for testimonials." Each deliverable got its own line in `approvals.md` with its hash.

## costs.md (illustrative figures)

```
# Costs: spoke-and-chain run 2026-03-02
Source: the usage Claude Code reports with each subagent result (total tokens, tool uses, duration).
Price per million tokens (optional, fill in from your plan or API pricing): ____
| # | time | agent | task | total tokens | tool uses | duration | attempt |
|---|---|---|---|---|---|---|---|
| 1 | 09:12 | research-lead | research.md | 61,240 | 24 | 4m 10s | 1 |
| 2 | 09:20 | strategy-lead | strategy-map.md | 38,905 | 6 | 2m 31s | 1 |
| 3 | 10:02 | seo-lead | seo-plan.md | 52,118 | 19 | 3m 48s | 1 |
| ... |
| 14 | 11:40 | fact-checker | ad-copy.md | 22,430 | 9 | 1m 52s | 2 |
| total | | | | 512,880 | | 41m 05s | |
```

## The handoff

`handoff.md` lists the approved files, the open testimonial placeholder, and the manual next steps: create the search campaign from `ads/ads-plan.md` and press launch yourself, give `site/` to whoever updates the site, load the posts into the scheduler. Nothing was launched or published by the agents.

## A week of content, briefly

```
/content-week spoke-and-chain
```
- `news-scout` proposed 5 ideas, including a new city cycle lane opening (source: the council's own page) and an evergreen "the 3 sounds that mean your chain needs a mechanic".
- Gate A: Dana picked two: `| 2026-03-09 | A | POST-01 | APPROVED | - | Dana | "lane one, and the chain sounds" |`
- `content-writer` drafted both, `fact-checker` passed both, `content-designer` rendered 6 slides each and checked every PNG.
- Gate B: Dana approved POST-01 and asked for a shorter cover on POST-02; after the fix it was approved with a new hash.
- `publisher` recomputed both hashes, found them matching, scheduled both, listed the queue to confirm, and wrote `schedule.md`.
- Next Monday, `content-analyst` recorded both posts at 7 days in `brands/spoke-and-chain/metrics.md` and wrote: "fewer than 10 posts measured, no baseline yet, raw numbers only".
