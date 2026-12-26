---
name: Countable-dimensional
aliases: []
role: secondary
lean: TopologyByExample.CountableDimensionalSpace X
lean_invariant: TopologyByExample.Homeomorph.countableDimensionalSpace_iff
forms:
  adjective: countable-dimensional
  predicate: is countable-dimensional
  negation: is not countable-dimensional
  plural: are countable-dimensional
  plural_negation: are not countable-dimensional
---
## Definition

A space $X$ is **countable-dimensional** if $X$ can be written as a countable
union $X = \bigcup_{n \in \mathbb{N}} A_n$ of
[zero-dimensional](zero-dimensional.md) subspaces $A_n$, each with a base
of sets that are both open and closed in $A_n$.

## Motivation

A countable-dimensional space is a union of countably many [zero-dimensional](../theorems/zero-dimensional-implies-countable-dimensional.md) pieces, which allows infinite-dimensional spaces that are still built from simple ones. Every space [embeddable in a Euclidean space](../theorems/embeddable-in-euclidean-space-implies-countable-dimensional.md) is countable-dimensional, and so is every [CW-complex](../theorems/cw-complex-implies-countable-dimensional.md), of whatever dimension. The [Hilbert cube](../spaces/hilbert-cube/index.md) is not.
