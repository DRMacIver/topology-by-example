---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are T₀ spaces with a dispersion point are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, has-dispersion-point]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.closed_specialisation_dispersion_point X t h4 h5) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and has a
[dispersion point](../properties/has-dispersion-point.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

The dispersion point gives [closed specialisations](dispersion-point-t0-closed-specialisations.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
