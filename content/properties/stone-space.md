---
name: Stone space
aliases: []
role: secondary
cross_ids:
  pi-base: P000195
lean: CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X
lean_invariant: TopologyByExample.PropertyCombinations.StoneSpace.invariant
forms:
  adjective: a Stone space
  predicate: is a Stone space
  negation: is not a Stone space
  plural: are Stone spaces
  plural_negation: are not Stone spaces
---
## Definition

A space $X$ is **a Stone space** if it is [compact](compact.md), [Hausdorff](t2.md), and [totally disconnected](totally-disconnected.md).

## Motivation

Stone spaces are the [compact](../theorems/stone-space-implies-compact.md) [totally disconnected](../theorems/stone-space-implies-totally-disconnected.md) [Hausdorff](../theorems/stone-space-implies-t2.md) spaces, and they correspond to Boolean algebras: the clopen subsets of the space form the algebra. Every Stone space is [zero-dimensional](zero-dimensional.md), so there are enough clopen sets to describe the topology. The [Cantor set](../spaces/cantor-set/index.md) is the most familiar example, and the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is another. Every Stone space is [spectral](../theorems/stone-space-implies-spectral.md).
