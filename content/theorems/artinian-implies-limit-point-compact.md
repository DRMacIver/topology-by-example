---
name: Every Artinian space is limit point compact
kind: implication
hypotheses:
- artinian
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.ArtinianSpace.limitPointCompact
cross_ids:
  pi-base:
  - T000828
---
## Statement

Every Artinian space is limit point compact.

## Proof

For a subset $S$ choose a finite $F\subseteq S$ with $\overline F$ maximal among closures of finite subsets of $S$. This is possible by taking a minimal open complement. For each $x\in S$, adjoining $x$ to $F$ leaves its closure unchanged by maximality, so $S\subseteq\overline F$. If $S$ is infinite, take $x\in S\setminus F$. Every neighbourhood of $x$ meets $F$, so $x$ is an accumulation point of $S$. $\blacksquare$
