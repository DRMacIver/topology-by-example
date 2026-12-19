---
name: Asphericity for collectionwise Hausdorff countably metacompact T₀ spaces with a countable dispersion set
kind: implication
hypotheses: [t0, countably-metacompact, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseDispersion.aspherical_countable
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[$T_0$](../properties/t0.md) space.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Countable metacompactness and the countable dispersion set give every
point a [closed specialisation](countably-metacompact-dispersion-closed-specialisations.md).
Apply the [compact support criterion for asphericity](compact-curves-aspherical.md). $\blacksquare$
