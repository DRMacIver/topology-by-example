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

Unique homogeneity is an extreme symmetry condition combining
[homogeneity](homogeneous.md) with the absence of non-trivial point stabilisers
in the homeomorphism group. It arises in the study of topological rigidity and
autohomeomorphism groups, where determining which spaces admit a sharply
transitive homeomorphism group is a delicate structural question.
