---
name: 'Pseudonormality from countable compacta and countable dimension'
kind: implication
hypotheses: [collectionwise-hausdorff, countably-paracompact, compact-sets-countable, pointwise-countable-type, t0, countable-dimensional]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable X t h1 h2 h3 h4
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t h5
  (let _ := h2; inferInstance) h6)
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
and [countable dimension](../properties/countable-dimensional.md)
with [only countable compact subsets](../properties/compact-sets-countable.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives countable metacompactness. Thus every
point [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
Countability gives [compact closure to each compact set](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
