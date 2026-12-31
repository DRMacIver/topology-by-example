---
name: 'Countably paracompact collectionwise Hausdorff W-spaces with the fixed-point property are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, fixed-point-property]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4) h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

The fixed-point property gives a [closed specialisation of each point](fixed-point-property-closed-specialization.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
