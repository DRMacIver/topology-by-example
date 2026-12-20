---
name: Meta-Lindelöf refinements and torsion in collectionwise Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, t0, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_meta
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[$T_0$](../properties/t0.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md), then it has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The [closure of each point is compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
so it contains a closed point by $T_0$. Collectionwise Hausdorffness
[separates closed points from closed discrete sets](dimension-one-collectionwise-hausdorff-fixed-point-torsion.md)
missing them. Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
