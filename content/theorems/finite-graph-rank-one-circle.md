---
name: A first homology rank bound forcing the circle
kind: general
concerns:
  properties: [nondegenerate, connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.GraphRecognition.circle_of_rank_le_one
---
## Statement

Let $X$ be nondegenerate, connected and locally path connected, with
no [cut points](../properties/has-cut-point.md). Suppose $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $H_1(X;R)$ has rank at most one for any one nonzero commutative
ring $R$, then $X$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

By the [finite rank theorem](finite-graph-first-rank.md), $X$ is a
finite graph. Such a graph with no cut points [contains a circle](no-cut-point-contains-circle.md).
If this circle misses a point, there is a
[second circle with a different image](proper-circle-incomparable-circle.md).
Order the two circles so that the first has a point missing from the
second. Mark that point and any point of the second circle. The
[marked-circle theorem](independence-marked-circles.md) gives two
independent classes, contradicting the rank bound. Thus the first
circle exhausts $X$. $\blacksquare$
