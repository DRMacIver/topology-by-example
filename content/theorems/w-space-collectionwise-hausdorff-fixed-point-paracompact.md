---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces with the fixed-point property are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, fixed-point-property]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

The fixed-point property gives a [closed specialisation of each point](fixed-point-property-closed-specialization.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
