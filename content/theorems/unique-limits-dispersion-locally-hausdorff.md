---
name: Hausdorff neighbourhoods under unique sequential limits and countable dispersion
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_of_curve
lean_proof: TopologyByExample.MonotoneLight.locallyHausdorff_of_curve TopologyByExample.CurveRank.of_dispersion h4
---
## Statement

Let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

The space is [$T_1$](unique-sequential-limits-implies-t1.md) and
[locally injectively path connected](unique-sequential-limits-locally-path-connected-implies-locally-injectively-path-connected.md).
Every continuous $I^2\to X$ [factors](curve-compact-factor.md) through
a compact Hausdorff space of dimension at most one by a map to that
space followed by a continuous injection. As in the
[weak Hausdorff case](weak-hausdorff-dimension-one-locally-hausdorff.md),
taking a further monotone–light factorisation gives the
[criterion for Hausdorff neighbourhoods](square-factorisation-locally-hausdorff.md).
$\blacksquare$
