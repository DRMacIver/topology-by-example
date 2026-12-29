---
name: Countable stars from countable extent and closed points
kind: general
concerns: {properties: [countable-extent, strongly-star-lindelof]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_closedPoints
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md).
Suppose there is a countable set $E\subseteq X$ such that each
singleton closure contains a closed point or meets $E$. Then $X$
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Given an open cover, choose a
[set $D$ with full star](separated-star-selection.md) meeting each
cover member in at most one point. The family of singleton closures
indexed by $D$ is
[discrete](discrete-closures-of-separated-set.md), hence locally finite.
Since none of its members is empty, the
[closed point criterion for locally finite families](countable-extent-locally-finite-closed-points.md)
makes $D$ countable. $\blacksquare$
