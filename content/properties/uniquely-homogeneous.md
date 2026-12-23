---
name: Uniquely homogeneous
aliases: [sharply homogeneous, sharply transitive homeomorphism group]
role: secondary
lean: TopologyByExample.UniquelyHomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.uniquelyHomogeneousSpace_iff
forms:
  adjective: uniquely homogeneous
  predicate: is uniquely homogeneous
  negation: is not uniquely homogeneous
  plural: are uniquely homogeneous
  plural_negation: are not uniquely homogeneous
---
## Definition

A space $X$ is **uniquely homogeneous** if for every pair of points $x, y \in X$,
there exists a unique autohomeomorphism $h \colon X \to X$ such that $h(x) = y$.

Equivalently, $\mathrm{Homeo}(X)$ acts sharply transitively (regularly) on $X$:
the space is [homogeneous](homogeneous.md) and every autohomeomorphism that fixes
a point is the identity. The empty space, every one-point space, and the two-point
[discrete](discrete.md) space are uniquely homogeneous.

## Motivation

In a uniquely homogeneous space exactly one autohomeomorphism carries a given point to another given point. The space has enough symmetry to be [homogeneous](../theorems/uniquely-homogeneous-implies-homogeneous.md), but no symmetry beyond that. The condition is restrictive: a [discrete uniquely homogeneous space is finite](../theorems/discrete-uniquely-homogeneous-implies-finite.md), and one that is [not connected is discrete](../theorems/uniquely-homogeneous-not-connected-implies-discrete.md). A [homogeneous space with abelian homeomorphism group](../theorems/homogeneous-abelian-homeo-implies-uniquely-homogeneous.md) is uniquely homogeneous. The [circle](../spaces/circle/index.md) is homogeneous but not uniquely homogeneous.
