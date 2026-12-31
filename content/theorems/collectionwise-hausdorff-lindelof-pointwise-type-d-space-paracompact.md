---
name: 'Paracompactness of Lindelöf collectionwise Hausdorff D-spaces of pointwise countable type'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, pointwise-countable-type, van-douwen-d-space]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_dSpace
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [paracompact](../properties/paracompact.md).

## Proof

In a D-space every nonempty closed set [contains a closed
point](d-space-closed-subset-point.md). Applied to $\overline{\{x\}}$, this
shows that every point $x$ specialises to a closed point.
Apply the [paracompactness
criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md).
$\blacksquare$
