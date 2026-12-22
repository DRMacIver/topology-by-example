---
name: Hereditarily realcompact
aliases: []
role: secondary
cross_ids:
  pi-base: P000215
lean: TopologyByExample.HereditarilyRealcompactSpace X
lean_invariant: TopologyByExample.Homeomorph.hereditaryRealcompact_iff
forms:
  adjective: hereditarily realcompact
  predicate: is hereditarily realcompact
  negation: is not hereditarily realcompact
  plural: are hereditarily realcompact
  plural_negation: are not hereditarily realcompact
---
## Definition

A space is **hereditarily realcompact** if every subspace is [realcompact](realcompact.md).

## Motivation

While [realcompactness](realcompact.md) is inherited by closed subspaces and products, it is not inherited by arbitrary subspaces; hereditary realcompactness requires every subspace to be realcompact. Every [hereditarily Lindelöf](hereditarily-lindelof.md) Tychonoff space is hereditarily realcompact, whereas deleting a single point from a compact space can destroy realcompactness if the deleted point is not a $G_\delta$-set. The property therefore connects the ring-theoretic notion of realcompactness to point-set covering and countability conditions.
