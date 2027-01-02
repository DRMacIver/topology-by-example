---
name: 'The compact subspace test at $G_\delta$ points'
kind: general
concerns:
  properties: [compact, k1-hausdorff, gdelta-points, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_gdelta
---
## Statement

Suppose $X$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md),
has [$G_\delta$ points](../properties/gdelta-points.md) and its
compact subspaces [cover convergence on countable sets](transversal-full-subspaces.md).
Then $X$ satisfies both the [full](../properties/full-transversal-dichotomy.md)
and [partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

## Proof

Every compact subspace $K$ is Hausdorff and inherits $G_\delta$
points. It has [pointwise countable type](../properties/pointwise-countable-type.md)
since $K$ itself is compact with the single outer neighbourhood $K$ in $K$. Thus $K$ is
[first countable](pointwise-countable-type-gdelta-points-first-countable.md).
A countable local base is a $cs^*$-network, so use the
[network test on this family](transversal-subspace-networks.md). $\blacksquare$
