---
name: Polish
aliases: []
role: secondary
cross_ids:
  pi-base: P000116
lean: TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X
lean_invariant: TopologyByExample.PropertyCombinations.Polish.invariant
forms:
  adjective: Polish
  predicate: is Polish
  negation: is not Polish
  plural: are Polish
  plural_negation: are not Polish
---
## Definition

A space $X$ is **Polish** if it is [separable](separable.md) and [completely metrizable](completely-metrizable.md).

## Motivation

Polish spaces are the central setting of descriptive set theory, measure theory, and probability, combining the topological tameness of [second-countable](second-countable.md) [metrizable](metrizable.md) spaces with the completeness needed for the [Baire](baire.md) category theorem. The class is closed under countable products and $G_\delta$ subspaces, and includes Euclidean spaces, separable Banach spaces, the Cantor space, and the irrationals. Every uncountable Polish space has the cardinality of the continuum and contains a homeomorphic copy of the Cantor space.
