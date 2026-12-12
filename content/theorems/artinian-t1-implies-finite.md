---
name: Every Artinian T₁ space is finite
kind: implication
hypotheses:
- artinian
- t1
conclusion: finite
status: lean
lean: TopologyByExample.ArtinianSpace.finite
cross_ids:
  pi-base:
  - T000824
---
## Statement

Every Artinian T₁ space is finite.

## Proof

For a subset $S$ choose a finite $F\subseteq S$ with $\overline F$ maximal among closures of finite subsets of $S$. This is possible by taking a minimal open complement. For each $x\in S$, adjoining $x$ to $F$ leaves its closure unchanged by maximality, so $S\subseteq\overline F$. Apply this to the whole space. Since finite sets are closed, the space equals $F$. $\blacksquare$
