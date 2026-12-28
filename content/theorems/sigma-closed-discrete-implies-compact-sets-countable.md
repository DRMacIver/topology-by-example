---
name: Compact subsets of σ-closed-discrete spaces are countable
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_sigmaClosedDiscrete
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md) space has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Write $X=\bigcup_{n\in\mathbb N}D_n$ with each $D_n$ closed and discrete.
For a compact $K\subseteq X$, the intersection $K\cap D_n$ is closed in $K$,
hence compact. It is discrete, so it is finite. Thus $K$ is a countable
union of finite sets. $\blacksquare$
