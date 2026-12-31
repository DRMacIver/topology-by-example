---
name: Hausdorff neighbourhoods in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points, locally-injectively-path-connected, semilocally-simply-connected]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_of_gdelta
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md)
and [$G_\delta$ points](../properties/gdelta-points.md). If $X$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

The $G_\delta$ condition [implies the $T_1$ axiom](gdelta-points-implies-t1.md).
As in the [proof of local simple connectivity](gdelta-dimension-one-local-simple.md),
every map of the square into $X$ factors through a Hausdorff space
without a simple closed curve by a map to $X$ with totally disconnected
fibres. Apply the [criterion for Hausdorff neighbourhoods](square-factorisation-locally-hausdorff.md).
$\blacksquare$
