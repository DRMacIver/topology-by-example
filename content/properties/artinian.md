---
name: Artinian
aliases: []
role: secondary
cross_ids:
  pi-base: P000226
lean: TopologyByExample.ArtinianSpace X
lean_invariant: TopologyByExample.ArtinianSpace.invariant
forms:
  adjective: Artinian
  predicate: is Artinian
  negation: is not Artinian
  plural: are Artinian
  plural_negation: are not Artinian
---
## Definition

A space is **Artinian** if every nonempty collection of open sets has a minimal member under inclusion.

## Motivation

Artinian spaces are the order-theoretic dual of [Noetherian](noetherian.md) spaces: they satisfy the descending chain condition on open sets, equivalently the ascending chain condition on closed sets. Every [finite](finite.md) space is Artinian, and every Artinian space is [Alexandrov](alexandrov.md), since the intersection of any family of open sets containing a point must stabilise at a minimal open neighbourhood. Artinian spaces arise naturally in order topology and in the study of spaces with well-founded lattices of open sets.
