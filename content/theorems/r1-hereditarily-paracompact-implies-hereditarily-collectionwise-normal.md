---
name: Hereditarily paracompact $R_1$ spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [r1, hereditarily-paracompact]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwise_of_r1_hereditaryParacompact
cross_ids:
  pi-base: [T000746]
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_1$](../properties/r1.md) space is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Two points distinguishable in a subspace are distinguishable in the
whole space. Restricting disjoint open neighbourhoods to the subspace
therefore shows that it is $R_1$. It is also paracompact, hence
[fully T₄](r1-paracompact-implies-fully-t4.md) and consequently
[collectionwise normal](fully-t4-implies-collectionwise-normal.md).
$\blacksquare$
