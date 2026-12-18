---
name: Small circles avoiding a countable set
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.circle_avoiding_countable_of_not_circle
concerns:
  properties: [homogeneous, locally-connected, has-cut-point]
  spaces: [circle]
---
## Statement

Let $X$ be a nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space that is not homeomorphic
to the [circle](../spaces/circle/index.md). Given any countable subset
$D$ of $X$, every nonempty open set $U$ contains a simple closed curve
disjoint from $D$.

## Proof

Choose a nonempty connected open subset $V$ of $U$.
The space $X$ has no isolated points, so Baire category excludes any
countable cover of $V$ by singletons. Thus $V\setminus D$ still has
more than one point. It is
[locally path connected](homogeneous-noncircle-countable-deletion-local-paths.md).
It is also [connected](homogeneous-noncircle-countable-deletion.md)
and remains so on deleting any one further point. It therefore
[contains a simple closed curve](no-cut-point-contains-circle.md).
$\blacksquare$
