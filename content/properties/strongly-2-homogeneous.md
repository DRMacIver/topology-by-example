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

Strong $2$-homogeneity measures a high degree of topological symmetry, going beyond [homogeneity](homogeneous.md) and [bihomogeneity](bihomogeneous.md) by allowing any ordered pair of distinct points to be carried to any other. Connected manifolds of dimension at least two and the Cantor space are strongly $2$-homogeneous, whereas the [real line](../spaces/real-line/index.md) is not because homeomorphisms of $\mathbb{R}$ must preserve or reverse the linear order. Together with [strong local homogeneity](strongly-locally-homogeneous.md), it is used to classify highly symmetric spaces and to study the algebraic structure of homeomorphism groups.
