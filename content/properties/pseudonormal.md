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

Pseudonormality separates disjoint closed sets when one of them is countable. For T₁ spaces it lies between [regularity](../theorems/t1-pseudonormal-implies-regular.md), where one of the sets is a point, and [normality](../theorems/normal-implies-pseudonormal.md). For [countable](../theorems/pseudonormal-countable-implies-normal.md) spaces it is the same as normality. The [Niemytzki plane](../spaces/niemytzki-plane/index.md) is regular but not pseudonormal, and [Vaughan's space](../spaces/vaughan-space/index.md) is pseudonormal but not normal.
