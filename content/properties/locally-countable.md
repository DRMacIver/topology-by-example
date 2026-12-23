---
name: Locally countable
role: secondary
cross_ids:
  pi-base: P000093
lean: TopologyByExample.LocallyCountableSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyCountableSpace_iff
forms:
  adjective: locally countable
  predicate: is locally countable
  negation: is not locally countable
  plural: are locally countable
  plural_negation: are not locally countable
---
## Definition

A space is **locally countable** if every point has a [countable](countable.md) neighbourhood.

## Motivation

Every point of a locally countable space has a countable neighbourhood. The space itself may be uncountable: the [ordinal space $\omega_1$](../spaces/omega-one/index.md) is an example. The property limits the behaviour of the space near each point. It implies [countable tightness](../theorems/locally-countable-implies-countable-tightness.md), and in [T₁](../theorems/locally-countable-t1-implies-gdelta-points.md) spaces it makes points $G_\delta$ sets. With a global covering condition it bounds the whole space, since a [locally countable Lindelöf space is countable](../theorems/locally-countable-lindelof-implies-countable.md).
