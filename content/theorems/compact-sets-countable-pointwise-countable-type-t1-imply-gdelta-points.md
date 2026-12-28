---
name: Countable compact sets of countable character give Gδ points
kind: implication
hypotheses: [compact-sets-countable, pointwise-countable-type, t1]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.CompactSetsCountable.gdeltaPoints
---
## Statement

A [T₁](../properties/t1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
whose [compact subsets are countable](../properties/compact-sets-countable.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x$ and choose a compact $K$ containing $x$ with a countable
neighbourhood base of open sets. Their intersection is exactly $K$,
since the complement of each singleton outside $K$ is a neighbourhood
of $K$. Intersect further with the open sets $X\setminus\{y\}$ for
$y\in K\setminus\{x\}$. There are only countably many, and the
resulting intersection is $\{x\}$. $\blacksquare$
