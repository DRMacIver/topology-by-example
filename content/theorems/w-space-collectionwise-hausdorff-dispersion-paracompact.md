---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are countably metacompact T₀ spaces with a countable dispersion set are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, countably-metacompact, has-countable-dispersion-set]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.DispersionMinimal.closedPoint X t h6 h5 h4) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Each point [specialises to a closed point](dispersion-closed-specialisation.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
