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

Because [collectionwise normality](collectionwise-normal.md) is not inherited by arbitrary subspaces, its hereditary strengthening is needed when separation of discrete families must hold on every subset, not only on the whole space. Every [metrizable](metrizable.md) space and every [hereditarily paracompact](hereditarily-paracompact.md) [$T_2$](t2.md) space is hereditarily collectionwise normal, and the property implies [complete normality](completely-normal.md). It is therefore a natural intermediate condition between [completely normal](completely-normal.md) and [hereditarily paracompact](hereditarily-paracompact.md) spaces.
