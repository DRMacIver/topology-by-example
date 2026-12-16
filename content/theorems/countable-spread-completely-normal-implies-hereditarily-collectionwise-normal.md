---
name: Completely normal spaces of countable spread are hereditarily collectionwise normal
kind: implication
hypotheses: [countable-spread, completely-normal]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwiseNormal_of_countableSpread
cross_ids:
  pi-base: [T000663]
---
## Statement

Every [completely normal](../properties/completely-normal.md) space of
[countable spread](../properties/countable-spread.md) is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Every subspace is normal by complete normality. It still has countable
spread, since its discrete subspaces are discrete subspaces of the original
space. Hence it is [collectionwise normal](countable-spread-normal-implies-collectionwise-normal.md).
$\blacksquare$
