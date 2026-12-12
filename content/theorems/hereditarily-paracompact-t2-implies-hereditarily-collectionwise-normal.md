---
name: Hereditarily paracompact Hausdorff spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [hereditarily-paracompact, t2]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwise_of_hereditarilyParacompact
---
## Statement

Hereditarily paracompact Hausdorff spaces are hereditarily collectionwise normal.

## Proof

Every subspace is paracompact and Hausdorff, hence fully T₄. It is therefore [strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md) and thus [collectionwise normal](strongly-collectionwise-normal-implies-collectionwise-normal.md). $\blacksquare$
