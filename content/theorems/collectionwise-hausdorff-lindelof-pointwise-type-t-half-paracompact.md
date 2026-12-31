---
name: 'Paracompactness of Lindelöf collectionwise Hausdorff $T_{1/2}$ spaces of pointwise countable type'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, pointwise-countable-type, t-half]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_tHalf
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md) [$T_{1/2}$](../properties/t-half.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
is [paracompact](../properties/paracompact.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
The [paracompactness criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md)
therefore applies. $\blacksquare$
