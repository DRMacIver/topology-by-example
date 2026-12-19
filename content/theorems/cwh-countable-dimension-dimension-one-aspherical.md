---
name: Asphericity for collectionwise Hausdorff countably metacompact countable-dimensional T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, countable-dimensional, collectionwise-hausdorff, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseOne.aspherical_layers
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[countable-dimensional](../properties/countable-dimensional.md) [$T_0$](../properties/t0.md) space.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Specialisation chains are countable and point closures are
countably compact. Hence every point has a
[closed specialisation](t0-countably-metacompact-countable-dimensional-closed-point.md).
Apply the [compact support criterion for asphericity](compact-curves-aspherical.md). $\blacksquare$
