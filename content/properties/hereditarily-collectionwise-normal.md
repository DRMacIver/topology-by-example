---
name: Hereditarily collectionwise normal
role: secondary
cross_ids:
  pi-base: P000108
lean: TopologyByExample.HereditarilyCollectionwiseNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditaryCollectionwise_iff
forms:
  adjective: hereditarily collectionwise normal
  predicate: is hereditarily collectionwise normal
  negation: is not hereditarily collectionwise normal
  plural: are hereditarily collectionwise normal
  plural_negation: are not hereditarily collectionwise normal
---
## Definition

A space is **hereditarily collectionwise normal** if each of its subspaces is [collectionwise normal](collectionwise-normal.md).

## Motivation

A subspace of a [collectionwise normal](../theorems/hereditarily-collectionwise-normal-implies-collectionwise-normal.md) space need not be collectionwise normal: the [Tychonoff plank](../spaces/tychonoff-plank/index.md) is compact Hausdorff but has subspaces that are not. Requiring it of all subspaces gives a property that implies [complete normality](../theorems/hereditarily-collectionwise-normal-implies-completely-normal.md). It holds in every [hereditarily paracompact Hausdorff](../theorems/hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal.md) space and in every [monotonically normal](../theorems/monotonically-normal-implies-hereditarily-collectionwise-normal.md) space.
