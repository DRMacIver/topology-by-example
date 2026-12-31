---
name: 'Pseudonormality from pointwise countable type and countable dispersion'
kind: implication
hypotheses: [collectionwise-hausdorff, t0, has-countable-dispersion-set, countably-paracompact, pointwise-countable-type]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_dispersion
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives countable metacompactness, so every
point [specialises to a closed point](dispersion-closed-specialisation.md).
The countable dispersion set ensures that
[compact sets have compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
