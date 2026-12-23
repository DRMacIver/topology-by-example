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

In a locally finite space every point has a finite neighbourhood, and hence a smallest one, so the space is [Alexandrov](../theorems/locally-finite-implies-alexandrov.md). Such spaces are combinatorial objects like [finite](../theorems/finite-implies-locally-finite.md) spaces, but may be infinite. The property is meant for spaces with weak separation, since a T₁ locally finite space is [discrete](discrete.md). It implies being [locally countable](../theorems/locally-finite-implies-locally-countable.md) and [anticompact](../theorems/locally-finite-implies-anticompact.md).
