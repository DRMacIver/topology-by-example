---
name: Continuum
aliases: []
role: secondary
cross_ids:
  pi-base: P000188
lean: CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X
lean_invariant: TopologyByExample.PropertyCombinations.ContinuumSpace.invariant
forms:
  adjective: a continuum
  predicate: is a continuum
  negation: is not a continuum
  plural: are continua
  plural_negation: are not continua
---
## Definition

A space $X$ is **a continuum** if it is [compact](compact.md), [Hausdorff](t2.md), and [connected](connected.md).

## Motivation

Continua are the central objects of continuum theory, generalising intervals, circles, spheres, and manifolds to arbitrary compact connected Hausdorff spaces. They support a rich structure theory—including irreducibility, indecomposability, and Peano continua—while examples such as the [topologist's sine curve](../spaces/topologists-sine-curve/index.md) show that a continuum need not be [path connected](path-connected.md) or [locally connected](locally-connected.md).
