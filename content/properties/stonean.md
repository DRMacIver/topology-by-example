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

Stonean spaces are the [compact](../theorems/stonean-implies-compact.md) [extremally disconnected](../theorems/stonean-implies-extremally-disconnected.md) [Hausdorff](../theorems/stonean-implies-t2.md) spaces. They are the [Stone spaces](stone-space.md) whose Boolean algebra of clopen sets is complete. The [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is Stonean, and the [Cantor set](../spaces/cantor-set/index.md) is a Stone space that is not. Since extremal disconnectedness excludes nontrivial convergent sequences, a metrizable Stonean space is finite.
