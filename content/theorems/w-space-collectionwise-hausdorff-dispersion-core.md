---
name: 'Core-compact collectionwise Hausdorff W-spaces that are countably metacompact T₀ spaces with a countable dispersion set are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, core-compact, t0, countably-metacompact, has-countable-dispersion-set]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_core
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_core X t h1 h2
  (@TopologyByExample.DispersionMinimal.closedPoint X t h6 h5 h4) h3
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point [specialises to a closed point](dispersion-closed-specialisation.md).
Apply the [core-compactness criterion](w-space-collectionwise-hausdorff-core-test.md). $\blacksquare$
