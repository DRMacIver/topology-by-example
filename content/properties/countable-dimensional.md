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
[zero-dimensional](zero-dimensional.md) subspaces $A_n$.

## Motivation

Countable-dimensionality extends finite dimension theory to infinite-dimensional spaces, since every finite-dimensional [separable](separable.md) [metrizable](metrizable.md) space is a finite union of [zero-dimensional](zero-dimensional.md) subspaces. It separates well-behaved infinite-dimensional spaces from strongly infinite-dimensional ones such as the [Hilbert cube](../spaces/hilbert-cube/index.md), which cannot be decomposed into countably many zero-dimensional pieces.
