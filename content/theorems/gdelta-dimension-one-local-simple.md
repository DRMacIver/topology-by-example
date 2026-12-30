---
name: Local simple connectivity in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.MonotoneLight.localSimple_of_gdelta
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md)
and [$G_\delta$ points](../properties/gdelta-points.md). If $X$ is
[locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

By [monotone–light factorisation](gdelta-dimension-one-factorisation.md),
every continuous $I^2\to X$ factors through a compact Hausdorff space
$Y$ of dimension at most one. The first map is onto with connected
fibres and the second has totally disconnected fibres. Every map
$I^2\to S^1$ has a continuous real argument by contractibility of
the square and the homotopy lifting property of the exponential
covering. Hence $Y$ [contains no circle](monotone-image-no-circle.md).
The [square factorisation criterion](square-factorisation-local-simple.md)
gives local simple connectivity. $\blacksquare$
