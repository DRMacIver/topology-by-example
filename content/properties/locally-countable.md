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

Local countability is the local analogue of being [countable](countable.md), allowing a space to have uncountably many points while remaining countable around every point. It generalises both [locally finite](locally-finite.md) spaces and [discrete](discrete.md) spaces, and arises naturally in disjoint unions of countable spaces as well as in certain ordered and scattered constructions. Under global covering assumptions such as the Lindelöf property, local countability forces the entire space to be countable.
