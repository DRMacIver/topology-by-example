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

Polish spaces are the [separable](../theorems/polish-implies-separable.md) [completely metrizable](../theorems/polish-implies-completely-metrizable.md) spaces, and are the usual setting of descriptive set theory. They include the [real line](../spaces/real-line/index.md), the [Cantor set](../spaces/cantor-set/index.md) and the [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md). Completeness makes them [Baire](baire.md) spaces, while separability gives them a countable base and limits them to at most $\mathfrak c$ points. The [rationals](../spaces/rationals/index.md) are separable and metrizable but not Polish.
