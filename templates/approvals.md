# Approvals

The record of every human decision in this run. Only the orchestrating session writes here, and only after a human said the decision in words. An approval given in chat but not written here does not count. Agents never write to this file.

| date | gate | item | decision | hash | who | their words |
|---|---|---|---|---|---|---|

## Gates
- `/deliver`: gate `1` (strategy), gate `2` (each deliverable).
- `/content-week`: gate `A` (which ideas to make), gate `B` (each finished post).

## Decisions
`APPROVED`, `CHANGES` (with what), `REJECTED`, `DROPPED`, `ESCALATED-ACCEPTED` (the human accepts an item that failed review, knowingly).

## Hash
The hash ties an approval to the exact content approved. If the content changes, the hash changes, and the approval no longer applies.

One file (deliverables, strategy map):
```
{ sha256sum 2>/dev/null || shasum -a 256; } < path/to/file | cut -c1-12
```

A post (draft plus its assets), used at gate B and checked again by the publisher:
```
cat drafts/<POST-ID>.md assets/<POST-ID>/* 2>/dev/null | { sha256sum 2>/dev/null || shasum -a 256; } | cut -c1-12
```
Run these from the run folder, in Bash (Git Bash on Windows). Use `-` for gate A, where nothing has been made yet.

## Example
| date | gate | item | decision | hash | who | their words |
|---|---|---|---|---|---|---|
| 2026-03-02 | 1 | strategy/strategy-map.md | APPROVED | 4be19a03c2d7 | Owner | "go, but no paid social yet" |
| 2026-03-09 | B | POST-02 | APPROVED | 27a3d1bcee20 | Owner | "yes, ship it" |
