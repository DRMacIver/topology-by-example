---
name: Cofinite spaces are $W$-spaces
kind: implication
hypotheses:
- has-cofinite-topology
conclusion: w-space
status: lean
lean: TopologyByExample.WSpace.cofinite
cross_ids:
  pi-base:
  - T000798
---
## Statement

Cofinite spaces are $W$-spaces.

## Proof

At $x$, exclude all earlier replies other than $x$. Every neighbourhood misses only finitely many points, each of which can occur at most once. $\blacksquare$
