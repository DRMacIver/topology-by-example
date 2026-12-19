---
name: Closed discrete kernels and torsion in dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, van-douwen-d-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_dSpace
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is a [van Douwen D-space](../properties/van-douwen-d-space.md),
then it has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x$ and assign the whole space to the points of
$F=\overline{\{x\}}$, and its open complement to all other points.
To cover $x$ a closed discrete kernel must meet $F$. Each point of
the kernel is closed in $X$, so $x$ specialises to a closed point.
Collectionwise Hausdorffness
[separates closed points from closed discrete sets](dimension-one-collectionwise-hausdorff-fixed-point-torsion.md)
missing them. Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
