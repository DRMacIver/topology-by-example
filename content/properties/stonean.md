---
name: Stonean
aliases: []
role: secondary
cross_ids:
  pi-base: P000119
lean: CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X
lean_invariant: TopologyByExample.PropertyCombinations.Stonean.invariant
forms:
  adjective: Stonean
  predicate: is Stonean
  negation: is not Stonean
  plural: are Stonean
  plural_negation: are not Stonean
---
## Definition

A space $X$ is **Stonean** if it is [compact](compact.md), [Hausdorff](t2.md), and [extremally disconnected](extremally-disconnected.md).

## Motivation

Stonean spaces are the topological duals of complete Boolean algebras under Stone duality, strengthening the class of [Stone spaces](stone-space.md) by requiring the closure of every open set to be open. In functional analysis they appear as the maximal ideal spaces of commutative von Neumann algebras and as the projective objects in the category of compact Hausdorff spaces. The Stone–Čech compactification of any discrete space is Stonean, whereas no infinite metrizable space can be Stonean.
