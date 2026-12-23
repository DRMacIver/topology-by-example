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

Artinian spaces are dual to [Noetherian](noetherian.md) ones: every descending chain of open sets is eventually constant, instead of every ascending one. Every [space with finitely many open sets](../theorems/finitely-many-open-sets-implies-artinian.md) is Artinian. In an Artinian space each point has a smallest neighbourhood, so the space is [Alexandrov](../theorems/artinian-implies-alexandrov.md) and can be studied through its specialisation preorder. The condition is restrictive in the presence of separation: a [T₁ Artinian space is finite](../theorems/artinian-t1-implies-finite.md).
