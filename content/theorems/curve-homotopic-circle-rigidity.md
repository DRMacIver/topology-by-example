---
name: Homotopic injective circles have the same image
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.CurveRank.range_eq_of_homotopic
---
## Statement

Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

If $e,f:S^1\to X$ are homotopic continuous injections, then
$e(S^1)=f(S^1)$. The homotopy may pass through arbitrary continuous maps.

## Proof

Homotopy invariance says that $e$ and $f$ give the same image of a
generator of $H_1(S^1;\mathbb Z)$ in $H_1(X;\mathbb Z)$. If the
circles had different images, one would contain a point outside
the other. Put it first and mark this point. Mark any point of the
second circle. The [two classes would be independent](independence-marked-circles.md),
a contradiction. $\blacksquare$
