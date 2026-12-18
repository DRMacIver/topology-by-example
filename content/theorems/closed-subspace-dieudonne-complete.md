---
name: 'Closed subspaces of Dieudonné complete spaces are Dieudonné complete'
kind: general
concerns:
  properties: [dieudonne-complete]
status: lean
lean: TopologyByExample.DieudonneCompleteSpace.of_closedEmbedding
---
## Statement

Every closed subspace of a [Dieudonné complete](../properties/dieudonne-complete.md)
space is Dieudonné complete.

## Proof

Let $A$ be closed in $X$ and restrict a complete compatible uniformity
on $X$ to $A$. A Cauchy filter on $A$ maps under inclusion to a Cauchy
filter on $X$, so has a limit in $X$. Since $A$ is closed, this limit
lies in $A$ and is a limit for the original filter on $A$. $\blacksquare$
