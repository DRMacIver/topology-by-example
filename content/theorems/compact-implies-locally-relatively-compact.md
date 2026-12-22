---
name: Compact spaces are locally relatively compact
kind: implication
hypotheses: [compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.LocallyRelativelyCompactSpace.of_compactSpace
cross_ids:
  pi-base: [T000006]
---
## Statement

Every compact space is
[locally relatively compact](../properties/locally-relatively-compact.md): every
point lies in an open set with compact closure.

## Proof

Let $X$ be compact and $x \in X$. The set $X$ is open, contains $x$, and its
closure $X$ is compact. $\blacksquare$
