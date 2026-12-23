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

Closed subspaces of a [realcompact](../theorems/hereditarily-realcompact-implies-realcompact.md) space are realcompact, but arbitrary subspaces need not be. For example, the [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is compact, while its subspace [$\omega_1$](../spaces/omega-one/index.md) is not realcompact. The hereditary property holds in every [hereditarily Lindelöf Tychonoff](../theorems/hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact.md) space.
