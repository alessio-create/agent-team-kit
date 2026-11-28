<img src="docs/media/banner.svg" width="100%" alt="Agent Team Kit: Claude Code agents that run real marketing work. 17 agents in 2 packs, /deliver and /content-week, MIT.">

# Agent Team Kit

**Two teams of AI agents for Claude Code that do real marketing work, and stop for your approval before anything goes out.**

A marketing pack that takes one client from brief to approved deliverables: research, strategy, SEO, ads, copy, email, website, landing page, design. A content pack that runs one brand's week: find and verify ideas, write, check, design, schedule. In both, agents draft and a human approves. Every claim is checked at its source, every review comes with evidence, and every agent writes down one lesson per job so the team gets better over time.

I run my own client and content work on Claude Code. These are the roles and rules that held up, rewritten from scratch for any business.

## The two packs

**Marketing delivery pack** (12 agents, skill `/deliver`)

| Agent | Job |
|---|---|
| `research-lead` | Business, market, competitors and live presence, every fact sourced |
| `strategy-lead` | Positioning, channels to use and to skip, journey, 90-day order |
| `seo-lead` | Keywords with real data, local SEO, AI-answer questions, technical rules |
| `ads-lead` | Campaign structure, budget math, tracking, ad copy. Never launches |
| `copywriter` | Messaging sheet, proof bank, social and sales copy |
| `email-writer` | Sequences and newsletters. Drafts only, never sends |
| `website-lead` | Sitemap, page copy, on-page SEO, optional build |
| `landing-page-lead` | Funnel choice, page architecture with tracking, then copy |
| `designer` | Design system as CSS tokens, rendered and checked visual assets |
| `fact-checker` | A verdict per claim against its source. PASS or STOP |
| `design-critic` | Measured review of built pages and assets. SHIP or REWORK |
| `coach` | Turns lessons and your verdicts into one change per agent |

**Content pack** (5 agents plus the shared `fact-checker` and `coach`, skill `/content-week`)

| Agent | Job |
|---|---|
| `news-scout` | Finds the week's stories in the brand's territory, verified at the primary source |
| `content-writer` | Carousels, posts, threads, short video scripts, from verified facts only |
| `content-designer` | Renders posts to PNG in the brand's visual system and checks every slide |
| `publisher` | Schedules only approved posts whose content hash still matches. Never publishes now |
| `content-analyst` | Measures each post once at 7 days, against the brand's own baseline |

## The pipelines

`/deliver`, one client:

```mermaid
flowchart TD
    B["brief.md"] --> R["research-lead"]
    R --> S["strategy-lead"]
    S --> G1{{"Gate 1: you approve the strategy"}}
    G1 --> W1
    subgraph W1["Production wave 1, in parallel"]
        SEO["seo-lead"]
        ADS["ads-lead"]
        CP["copywriter"]
        EM["email-writer"]
        DS["designer"]
    end
    W1 --> W2
    subgraph W2["Wave 2: needs the SEO plan and design system"]
        WEB["website-lead"]
        LP["landing-page-lead"]
    end
    W2 --> REV
    subgraph REV["Review loop"]
        FC["fact-checker on every claim"]
        DC["design-critic on built pages"]
    end
    REV -->|"fails: back to the author, max 2 retries"| W1
    REV --> G2{{"Gate 2: you approve the deliverables"}}
    G2 --> H["handoff.md"]
```

`/content-week`, one brand:

```mermaid
flowchart LR
    AN["content-analyst measures last week"] --> NS["news-scout proposes verified ideas"]
    NS --> GA{{"Gate A: you pick"}}
    GA --> CW["content-writer drafts"]
    CW --> FC["fact-checker"]
    FC -->|"STOP: max 2 retries"| CW
    FC --> CD["content-designer renders"]
    CD --> GB{{"Gate B: you approve each post"}}
    GB --> PB["publisher schedules approved posts"]
    PB --> CO["coach: one change per agent"]
    CO -.->|"next week"| AN
```

## The rules every agent follows

- **Agents draft, a human approves.** Two gates per pipeline. An approval counts only when it is written in `approvals.md` with your exact words. Nothing is launched, sent, deployed or published without it, and nothing is ever published immediately.
- **Missing facts become `[TO VERIFY]`, never invented.** No made-up numbers, reviews, testimonials, volumes or benchmarks. You see every open placeholder at the gate.
- **Reviewers judge with evidence.** The fact-checker quotes the source for each claim. The design-critic measures contrast, overflow and layout on the rendered page. No proof, no finding. Failed work goes back to its author at most twice, then it comes to you.
- **Approvals are tied to content.** Each approval stores a short hash of what you approved. If the content changes afterwards, the publisher refuses to schedule it until you approve again.
- **One lesson line per job.** Every agent appends one line to its lessons file. Your verdicts at the gates are written there too, word for word. The coach turns what repeats into one change per agent.

## Install

Windows:
```powershell
git clone https://github.com/alessio-create/agent-team-kit
cd agent-team-kit; .\install.ps1 -Pack both
```

macOS / Linux:
```sh
git clone https://github.com/alessio-create/agent-team-kit
cd agent-team-kit && sh install.sh both
```

Pick `marketing`, `content` or `both`; with no argument the installer asks. It copies:
- agents to `~/.claude/agents/` (flat: Claude Code loads agents from that folder only),
- skills to `~/.claude/skills/<name>/SKILL.md` (one folder deep: Claude Code does not find skills nested deeper),
- empty lessons files to `~/.claude/lessons/`,
- templates to `~/.claude/agent-team-kit/templates/`.

It **never overwrites** a file you already have, and prints what it added and what it skipped. If you already have an agent with the same name (for example `coach` or `fact-checker` from claude-code-os), yours stays. Restart Claude Code after installing.

Optional, for the agents that use them: an SEO data connector (keyword volumes, SERPs), a social scheduling connector for the publisher, analytics connectors for the analyst, and Playwright or a Chromium browser for rendering and page review. Without them the agents say what they could not do instead of guessing.

## Quick start

These examples use a made-up business. See [examples/bike-repair-shop.md](examples/bike-repair-shop.md) for what a full run looks like.

**Marketing delivery:**
```
/deliver spoke-and-chain
A bike repair shop in Millbrook, two mechanics, same-day repairs, wants more bookings from people within 10 km. Ad budget unknown. Site is old.
```
Claude creates `runs/spoke-and-chain-<date>/`, fills `brief.md` from what you wrote, asks you for the missing fields, then runs research and strategy. At Gate 1 you get a one-page summary to approve or change. After production and review, Gate 2 shows every deliverable with its review verdict, the client claims you need to confirm, and the open `[TO VERIFY]` items.

**Content week:**
```
/content-week spoke-and-chain
```
The first time, Claude helps you fill `brands/spoke-and-chain/brand-voice.md` (territory, audience, slots, visual rules). Then the scout proposes verified ideas, you pick, and you approve each finished post before the publisher schedules it.

## How costs are logged

Every run has a `costs.md` with one line per agent call: the agent, the task, the total tokens, tool uses and duration **that Claude Code reports with each subagent result**. If Claude Code reports nothing for a call, the line says `not reported`. No prices are invented. At the top there is an empty field for your own price per million tokens; fill it in and the run adds an approximate total (one blended price, since Claude Code reports a single total token count per subagent). The orchestrating session's own tokens are not in the ledger.

## Run folder

```
runs/<client>-<date>/          /deliver
  brief.md  approvals.md  costs.md  handoff.md
  research/  strategy/  seo/  ads/  copy/  email/  site/  landing/  design/  reviews/

brands/<brand>/                /content-week, kept across weeks
  brand-voice.md  metrics.md
runs/<brand>-<date>/
  analysis.md  scout.md  approvals.md  costs.md  schedule.md  drafts/  assets/  reviews/
```

## Memory and the lessons loop

The lessons files and the coach are explained in [lessons/README.md](lessons/README.md). For session memory that writes itself, shared rules, and skills that improve from real use, see [claude-code-os](https://github.com/alessio-create/claude-code-os). The two kits use the same lessons format and paths.

## Prior art and thanks

Every agent here was studied against the best open agents and skills published for the same job, then rewritten in this kit's own words. No text was copied; these projects shaped the ideas, and they are worth reading on their own:

- [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) (MIT): copywriting, email, CRO, ads, SEO and measurement skills. The single biggest influence.
- [anthropics/skills](https://github.com/anthropics/skills) and [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) (Apache-2.0): frontend design, skill writing, email sequences, competitive briefs, campaign plans.
- [obra/superpowers](https://github.com/obra/superpowers) (MIT): how to write skills and run subagents with clear status reports.
- [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo) (MIT): local SEO, keyword clustering, AI search.
- [retieedra-profound/skills-marketing-library](https://github.com/retieedra-profound/skills-marketing-library) (MIT): awareness-led copy and editing restraint.
- [wshobson/agents](https://github.com/wshobson/agents) (MIT) and [elvisun/newsjack](https://github.com/elvisun/newsjack) (MIT): evidence handling and news triage.
- [vercel-labs/web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines) (MIT), [pbakaus/impeccable](https://github.com/pbakaus/impeccable) (Apache-2.0), [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) (MIT) and [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (MIT): measurable interface quality, critique and accessibility.
- [cliffyan28/fact-checker](https://github.com/cliffyan28/fact-checker) (MIT): claim decomposition and verdicts.
- [thatrebeccarae/claude-marketing](https://github.com/thatrebeccarae/claude-marketing) (MIT) and [VoltAgent/awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents) (MIT): content workflows and orchestration patterns.
- [humanlayer/12-factor-agents](https://github.com/humanlayer/12-factor-agents): principles for reliable agents.
- Standards and methods: [WCAG 2.2](https://www.w3.org/TR/WCAG22/) (W3C), the [SIFT method](https://hapgood.us/2019/06/19/sift-the-four-moves/) (Mike Caulfield), Google's Search Central and Ads documentation, and Anthropic's "Building effective agents".

## License

MIT. Built by [Alessio D'Aleo](https://github.com/alessio-create) with Claude Code.
