---
name: Weighted subset cones of totally path disconnected continua have dimension greater than one
kind: general
concerns:
  properties: [compact, connected, metrizable, totally-path-disconnected, dim-at-most-one]
status: lean
lean: TopologyByExample.WeightedSubsetCone.not_dimAtMostOne
---
## Statement

Let $C$ be a nondegenerate compact connected
[totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. For $m\le0$ its
[weighted subset cone](weighted-subset-cone.md) $X_m$ has covering
dimension greater than one.

## Proof

If it had dimension at most one, then being a nondegenerate compact
contractible metric space it would be a
[dendroid](contractible-curve-dendroid.md). In a dendroid every
subcontinuum [contains the arc](dendroid-endpoints-exist.md) between
any two of its distinct points.

Choose a [subcontinuum below the apex](weighted-subset-cone-rays.md)
meeting two rays. It contains points with distinct supports, so no
path in that subcontinuum joins them. Indeed, along such a path the
supports are continuous and admissible at height one, hence
[constant](weighted-sets-paths.md). This contradicts the arc property.
$\blacksquare$
