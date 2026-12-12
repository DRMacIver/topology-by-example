---
name: Every Artinian space is hereditarily separable
kind: implication
hypotheses:
- artinian
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.ArtinianSpace.hereditarilySeparable
cross_ids:
  pi-base:
  - T000832
---
## Statement

Every Artinian space is hereditarily separable.

## Proof

For a subset $S$ choose a finite $F\subseteq S$ with $\overline F$ maximal among closures of finite subsets of $S$. This is possible by taking a minimal open complement. For each $x\in S$, adjoining $x$ to $F$ leaves its closure unchanged by maximality, so $S\subseteq\overline F$. Thus $F$ is a finite dense subset of $S$. $\blacksquare$
