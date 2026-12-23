---
name: Ordinal space
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000190
lean: TopologyByExample.OrdinalTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.ordinalTopology_iff
forms:
  adjective: ordinal space
  predicate: is an ordinal space
  negation: is not an ordinal space
  plural: are ordinal spaces
  plural_negation: are not ordinal spaces
---
## Definition

An **ordinal space** is a space whose topology is the [order topology](linearly-orderable.md)
of some well order. Equivalently, it is homeomorphic to an ordinal with its
order topology, since each well order is order-isomorphic to an ordinal.

## Motivation

Ordinals with their order topology are easy to describe, and provide many examples with uncountable behaviour. They are [linearly orderable](../theorems/ordinal-space-implies-linearly-orderable.md), [scattered](../theorems/ordinal-space-implies-scattered.md) and [ultranormal](../theorems/ordinal-space-implies-ultranormal.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) separates several properties at once, since it is countably compact but neither compact nor paracompact. In fact every ordinal space that is not Lindelöf is [ω-bounded](../theorems/ordinal-space-not-lindelof-implies-omega-bounded.md).
