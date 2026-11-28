# The lessons loop

Agents forget everything between jobs. These files are how they stop repeating the same mistake.

```mermaid
flowchart LR
    J[Agent finishes a job] -->|one line| L[(lessons/agent.md)]
    H[Human decision at a gate] -->|VERDICT line, exact words| L
    L --> C[coach]
    C -->|one cited change per agent| A[agents/agent.md]
    A --> J
```

## How it works
1. **One line per job.** Every agent ends every job by appending one line to its own file:
   `- YYYY-MM-DD · rule · case`. The rule is what to do differently; the case is where it came from. Max 400 characters.
2. **Verdicts are the strongest signal.** When a human approves or rejects work at a gate, the orchestrating skill writes a `VERDICT` line with their exact words into the file of the agent whose work was judged.
3. **Clean runs are recorded too.** `- YYYY-MM-DD · ok · <job> ran clean`. The coach counts these as clean runs and never changes an agent because of them.
4. **The coach turns lines into instructions.** When an agent has 3 or more new rule lines, or one new VERDICT, the coach writes ONE change to that agent's file: the rule that would have prevented most of the lines, as a before and after diff, citing the lines by date. Changes to facts and contradictions with a verdict are applied; everything else waits in `_proposals.md` for the human.
5. **Files shrink as well as grow.** A line promoted into an agent file is deleted from the lessons file. Each lessons file stays under 40 lines. An agent file over 140 lines gets a cut, not an addition.

## Why no scores
A model grading its own team's output rewards longer, more confident text. The judges here are real mistakes and the human's own words.

## Where these files live
The installer copies them to `~/.claude/lessons/`. Agents read and write them there. If you already use the lessons system from [claude-code-os](https://github.com/alessio-create/claude-code-os), the formats and paths are the same, and the installer leaves your existing files alone. Shared rules for every agent can go in `~/.claude/lessons/LESSONS.md`.
