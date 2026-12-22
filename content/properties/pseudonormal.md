---
name: Pseudonormal
aliases: []
role: secondary
cross_ids:
  pi-base: P000165
lean: TopologyByExample.PseudonormalSpace X
lean_invariant: TopologyByExample.PseudonormalSpace.invariant
forms:
  adjective: pseudonormal
  predicate: is pseudonormal
  negation: is not pseudonormal
  plural: are pseudonormal
  plural_negation: are not pseudonormal
---
## Definition

A space is **pseudonormal** if any two disjoint closed sets, at least one of which is countable, have disjoint open neighbourhoods.

## Motivation

Pseudonormality is a natural intermediate separation axiom sitting strictly between [regularity](regular.md) (for [T₁](t1.md) spaces, where singletons are closed) and [normality](normal.md). It is strong enough to separate countable closed sets from disjoint closed sets, which suffices for several arguments that would otherwise require full normality. Classic non-normal spaces such as the Moore plane and certain Mrówka–Isbell spaces are studied in part through whether they remain pseudonormal.
