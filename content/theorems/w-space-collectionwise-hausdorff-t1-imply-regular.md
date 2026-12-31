---
name: 'Collectionwise Hausdorff T₁ W-spaces are regular'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, t1]
conclusion: regular
status: lean
lean: TopologyByExample.WSpace.regular_collectionwise
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_1$](../properties/t1.md) [$W$-space](../properties/w-space.md)
is [regular](../properties/regular.md).

## Proof

Each point is its own closed specialisation. Thus the
[closed point separation criterion](w-space-collectionwise-hausdorff-separation.md)
applies to every point and every closed set omitting it. $\blacksquare$
