---
name: Submetacompactness and torsion in collectionwise Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, t0, submetacompact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_submeta
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[$T_0$](../properties/t0.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [submetacompact](../properties/submetacompact.md), then it
has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Submetacompactness gives
[compact point closures](t0-submetacompact-nonempty-implies-has-closed-point.md),
so each contains a closed point by $T_0$. Collectionwise Hausdorffness
[separates closed points from closed discrete sets](dimension-one-collectionwise-hausdorff-fixed-point-torsion.md)
missing them. Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
