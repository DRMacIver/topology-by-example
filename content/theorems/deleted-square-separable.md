---
name: Countable support on the deleted square of a separable space
kind: general
concerns:
  properties: [t2, separable, gdelta-diagonal]
status: lean
lean: TopologyByExample.DeletedSquare.countable_support_of_separable
---
## Statement

Let $X$ be [separable](../properties/separable.md) and
[Hausdorff](../properties/t2.md), with a point $p$ all of whose
neighbourhoods have countable complement. Every continuous map
on the deleted square $\{(x,y)\in X^2:x\ne y\}$ to a Hausdorff space
with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
has countable support. That is, outside some countable set of indices
all rows agree on their common domains, and likewise for columns.

## Proof

If $X$ is countable, take all of it as the support. Otherwise $p$ is
nonisolated, so removing it from a countable dense set leaves a
countable dense set. This set admits no uncountable matching.
The [countable support theorem](deleted-square-countable-support.md)
applies. $\blacksquare$
