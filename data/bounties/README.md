# Curated Obstruction Bounties

Each file `<ID>.yaml` in this directory defines a curated **obstruction bounty**
targeting a specific minimal tuple of properties identified as blocking progress
on the combinatorial classification of topological spaces.

## Policy

- **Primary scoring vs. bounties:** Full property-assignment rows are the primary
  scored object (telescoping logarithmic bits at `20,000` points per effective
  bit on `main`, with a 7-day cooldown on newly added properties). Obstruction
  bounties award curated bonus points on top for cracking specific hard
  bottlenecks—especially those surfaced as large condensation-DAG sinks in
  priority studies.
- **No bounties on newly added properties:** Every property in `literals` must
  be past the 7-day new-property cooldown at `created_date`.
- **Half claims:** Just like open problems, proving one direction consistent
  with ZFC (`consistent` or `consistent_not`) earns half the bounty (`points // 2`)
  and moves the bounty to `half_claimed`; completing the resolution earns the
  remaining balance (`points - paid_points`).
- **Immutability:** Once a claim is recorded under `claims:`, its pinned `points`
  value is never reduced or rewritten.

## Schema

```yaml
id: TBE-BNT-0001
title: "Short mathematical description"
status: open                 # open | half_claimed | claimed | retired
literals: [compact, t2, "~sequentially-compact", "~contains-beta-nat"]
study: compact-hausdorff     # optional slice id
priority_study: true         # true for priority studies (higher bounty weight)
points: 15000
blocked_rows_at_creation: 90
created_date: "2026-12-17"
rationale: >-
  Mathematical explanation of why this obstruction blocks progress.
related_open_problems: []    # optional TBE-OP-* ids
claims: []                   # filled when resolved or half-resolved in Lean
```
