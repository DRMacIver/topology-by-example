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

Stone spaces are the topological duals of Boolean algebras under Stone duality, where the clopen subsets of a Stone space form the corresponding Boolean algebra and the points correspond to ultrafilters. Within [compact](compact.md) [Hausdorff](t2.md) spaces, total disconnectedness is equivalent to being [zero-dimensional](zero-dimensional.md), so Stone spaces are precisely the compact Hausdorff zero-dimensional spaces. They arise throughout algebra and logic as profinite groups, spectra of Boolean rings, and spaces of complete theories, with the Cantor space as the prototypical metrizable example.
