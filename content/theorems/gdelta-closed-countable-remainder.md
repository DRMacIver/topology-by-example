---
name: 'Adding countably many points outside a closed subspace of a T₁ space preserves $G_\delta$ spaces and $G_\delta$-diagonals'
kind: general
concerns:
  properties: [gdelta-space, gdelta-diagonal, t1]
status: lean
lean: TopologyByExample.CantorUltrafilter.closed_copy
---
## Statement

Let $Y$ be a closed subspace of a [T₁](../properties/t1.md) space $X$
with $X\setminus Y$ countable. Then $X$ is a
[$G_\delta$ space](../properties/gdelta-space.md) exactly when $Y$ is,
and $X$ has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
exactly when $Y$ does.

## Proof

Partition $X$ into $Y$ and the singletons of $X\setminus Y$.
The singletons are closed by T₁ and have both properties. Apply the
[countable closed partition test](gdelta-countable-closed-partition.md). $\blacksquare$
