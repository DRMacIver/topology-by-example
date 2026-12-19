---
name: σ-compactness of σ-relatively compact collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, sigma-relatively-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_sigma
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Write the space as a countable union of relatively compact sets.
Their [closures are compact](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md)
and still cover the space. $\blacksquare$
