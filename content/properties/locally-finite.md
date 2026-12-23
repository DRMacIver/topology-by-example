---
name: Locally finite
role: secondary
cross_ids:
  pi-base: P000094
lean: TopologyByExample.LocallyFiniteSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyFiniteSpace_iff
forms:
  adjective: locally finite
  predicate: is locally finite
  negation: is not locally finite
  plural: are locally finite
  plural_negation: are not locally finite
---
## Definition

A space is **locally finite** if every point has a [finite](finite.md) neighbourhood.

## Motivation

Local finiteness is the local analogue of being [finite](finite.md), requiring every point to have a finite neighbourhood even when the whole space is infinite. In any [$T_1$](t1.md) space it forces every singleton to be open, making the space [discrete](discrete.md), so genuinely non-discrete examples are necessarily non-$T_1$ and belong to the theory of [Alexandrov](alexandrov.md) spaces and finite-neighbourhood poset topologies. It sits between [finite](finite.md) and [locally countable](locally-countable.md) spaces.
