---
name: Scattered spaces are T₀
kind: implication
hypotheses: [scattered]
conclusion: t0
status: lean
lean: TopologyByExample.ScatteredSpace.t0Space
cross_ids:
  pi-base: [T000169]
---
## Statement

Every [scattered](../properties/scattered.md) space is
[T₀](../properties/t0.md).

## Proof

Let $X$ be scattered and let $x \ne y$ be points of $X$. Suppose, for a
contradiction, that every open set containing one of $x$ and $y$ contains the
other. Then every open set containing $x$ meets $S = \{x, y\}$ in the point
$y \ne x$, and every open set containing $y$ meets $S$ in the point $x \ne y$. So
no point of the nonempty set $S$ is isolated in $S$, contrary to scatteredness. So
some open set contains one of the two points but not the other. $\blacksquare$
