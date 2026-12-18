---
name: Completely normal spaces of countable spread are hereditarily collectionwise normal
kind: implication
hypotheses: [completely-normal, countable-spread]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwiseNormal_of_spread
---
## Statement

Every [completely normal](../properties/completely-normal.md) space of
[countable spread](../properties/countable-spread.md) is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Each subspace is normal and still has countable spread, since any
discrete subspace of it is discrete in the original space. Hence it is
[collectionwise normal](normal-countable-spread-implies-collectionwise-normal.md).
$\blacksquare$
