---
name: 'Completely normal hereditarily paracompact spaces are hereditarily collectionwise normal'
kind: implication
hypotheses: [completely-normal, hereditarily-paracompact]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwise_of_completelyNormal_hereditaryParacompact
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md) space is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Each subspace is normal and paracompact, hence
[fully $T_4$](normal-paracompact-implies-fully-t4.md). It is therefore
[strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md)
and in particular [collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md). $\blacksquare$
