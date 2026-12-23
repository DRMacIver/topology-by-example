---
name: Strongly 2-homogeneous
aliases: [2-transitive homeomorphism group, doubly transitive]
role: secondary
lean: TopologyByExample.StronglyTwoHomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff
forms:
  adjective: strongly 2-homogeneous
  predicate: is strongly 2-homogeneous
  negation: is not strongly 2-homogeneous
  plural: are strongly 2-homogeneous
  plural_negation: are not strongly 2-homogeneous
---
## Definition

A space $X$ is **strongly 2-homogeneous** if for every pair of distinct points
$x_1, x_2 \in X$ and every pair of distinct points $y_1, y_2 \in X$, there exists
an autohomeomorphism $h \colon X \to X$ such that $h(x_1) = y_1$ and
$h(x_2) = y_2$.

Equivalently, $\mathrm{Homeo}(X)$ acts $2$-transitively on $X$. In particular,
every strongly $2$-homogeneous space is [bihomogeneous](bihomogeneous.md) and
[homogeneous](homogeneous.md), and every space with at most one point is
vacuously strongly $2$-homogeneous.

## Motivation

In a strongly 2-homogeneous space any ordered pair of distinct points can be carried to any other by an autohomeomorphism. In particular two points can be exchanged, so the space is [bihomogeneous](../theorems/strongly-2-homogeneous-implies-bihomogeneous.md) and [homogeneous](homogeneous.md). The [real line](../spaces/real-line/index.md), the [circle](../spaces/circle/index.md) and the [sphere](../spaces/sphere/index.md) have the property. The [disjoint sum of two planes](../spaces/two-planes/index.md) is bihomogeneous but does not have it, because a pair in one plane cannot be carried to a pair in different planes.
