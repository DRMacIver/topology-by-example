---
name: 'Pseudonormality from first countability and the fixed-point property'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, first-countable, fixed-point-property]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_first_fixed
---
## Statement

Every [first countable](../properties/first-countable.md)
[countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with the [fixed-point property](../properties/fixed-point-property.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

The fixed-point property gives [closed specialisations](fixed-point-property-closed-specialization.md).
Apply the [first countability criterion](countably-paracompact-collectionwise-first-countable-pseudonormal-test.md). $\blacksquare$
