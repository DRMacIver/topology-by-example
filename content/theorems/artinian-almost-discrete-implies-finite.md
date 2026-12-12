---
name: Every almost discrete Artinian space is finite
kind: implication
hypotheses:
- artinian
- almost-discrete
conclusion: finite
status: lean
lean: TopologyByExample.ArtinianSpace.finite_of_almostDiscrete
cross_ids:
  pi-base:
  - T000827
---
## Statement

Every almost discrete Artinian space is finite.

## Proof

For a subset $S$ choose a finite $F\subseteq S$ with $\overline F$ maximal among closures of finite subsets of $S$. This is possible by taking a minimal open complement. For each $x\in S$, adjoining $x$ to $F$ leaves its closure unchanged by maximality, so $S\subseteq\overline F$. Apply this to the whole space. Each isolated point belongs to $F$ and there is only one other point. $\blacksquare$
