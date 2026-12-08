---
name: Every closed extension is Baire
kind: transfer
operator: closed-extension
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.ClosedExtension.baireSpace
---
## Statement

For every topological space $X$, the closed extension $X^+$ is [Baire](../properties/baire.md).

## Proof

The adjoined singleton $\{p\}$ is open and meets every nonempty open set of $X^+$. Hence every dense open subset of $X^+$ contains $p$, so any countable intersection of dense open subsets contains $p$ and is therefore dense. $\blacksquare$
