---
name: 'Paracompactness from pointwise countable type and countable metacompactness'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, t0, countably-metacompact, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_meta
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[countably metacompact](../properties/countably-metacompact.md)
[Lindelöf](../properties/lindelof.md) [$T_0$](../properties/t0.md) space
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [paracompact](../properties/paracompact.md).

## Proof

In a countably metacompact space
[each singleton closure is countably compact](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Here it is also Lindelöf, hence compact. A minimal nonempty closed
subset exists by compactness and Zorn's lemma and is a singleton
by $T_0$. Thus every point specialises to a closed point, as required
by the [paracompactness criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md). $\blacksquare$
