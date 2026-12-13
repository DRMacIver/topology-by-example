---
name: Every $W$-space is Fréchet–Urysohn
kind: implication
hypotheses:
- w-space
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.WSpace.frechet
cross_ids:
  pi-base:
  - T000474
---
## Statement

Every $W$-space is Fréchet–Urysohn.

## Proof

For $x\in\overline A$, play the winning strategy at $x$ and choose each reply in $A$. The resulting sequence tends to $x$. $\blacksquare$
