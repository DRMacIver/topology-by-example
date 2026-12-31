---
name: 'Pseudonormality of first countable countably paracompact collectionwise Hausdorff $T_0$ spaces of countable dimension'
kind: implication
hypotheses: [collectionwise-hausdorff, countably-paracompact, first-countable, t0, countable-dimensional]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_first_dimension
---
## Statement

Every [first countable](../properties/first-countable.md)
[countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[countable dimension](../properties/countable-dimensional.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness implies countable metacompactness, so each
point [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
Apply the [first countability criterion](countably-paracompact-collectionwise-first-countable-pseudonormal-test.md). $\blacksquare$
