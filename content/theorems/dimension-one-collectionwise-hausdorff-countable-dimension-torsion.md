---
name: Countable-dimensional layers and torsion in collectionwise Hausdorff spaces of covering dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, t0, countably-metacompact, countable-dimensional]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_layers
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[$T_0$](../properties/t0.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ is also [countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md),
then it has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness gives countably compact point closures.
Since each specialisation chain is countable, every point has a
[closed specialisation](t0-countably-metacompact-countable-dimensional-closed-point.md).
Collectionwise Hausdorffness
[separates closed points from closed discrete sets](dimension-one-collectionwise-hausdorff-fixed-point-torsion.md)
missing them. Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
