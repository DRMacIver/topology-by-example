---
name: Hausdorff neighbourhoods in weak Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, locally-path-connected, semilocally-simply-connected]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_of_curve
lean_proof: TopologyByExample.MonotoneLight.locallyHausdorff_of_curve TopologyByExample.CurveRank.of_weak h4
---
## Statement

Let $X$ be [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md). If $X$ is
[locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

The space is [$T_1$](weak-hausdorff-implies-t1.md) and
[locally arc connected](locally-path-connected-weak-hausdorff-implies-locally-arc-connected.md),
hence [locally injectively path connected](locally-arc-connected-implies-locally-injectively-path-connected.md).

Every continuous $I^2\to X$ [factors](curve-compact-factor.md) through a
compact Hausdorff space $K$ of dimension at most one by a map to $K$
followed by a continuous injection. Take the
[monotone–light factorisation](monotone-light-factorisation.md) of
$I^2\to K$ through $Y$. The light map $Y\to K$ gives
[$\dim Y\le 1$](light-map-dimension-bound.md), and its composite
with the injection into $X$ still has totally disconnected fibres.
Every map of the contractible square to the circle lifts to the real
line, so $Y$ [contains no circle](monotone-image-no-circle.md).
Apply the [criterion for Hausdorff neighbourhoods](square-factorisation-locally-hausdorff.md).
$\blacksquare$
