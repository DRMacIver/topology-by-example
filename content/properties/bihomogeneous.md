---
name: Bihomogeneous
aliases: []
role: secondary
lean: TopologyByExample.BihomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.bihomogeneousSpace_iff
forms:
  adjective: bihomogeneous
  predicate: is bihomogeneous
  negation: is not bihomogeneous
  plural: are bihomogeneous
  plural_negation: are not bihomogeneous
---
## Definition

A space $X$ is **bihomogeneous** if for every pair of points $x, y \in X$ there
exists a homeomorphism $h : X \to X$ such that $h(x) = y$ and $h(y) = x$.

Every bihomogeneous space is [homogeneous](homogeneous.md), and every space
that [admits a topological group structure](admits-topological-group-structure.md)
is bihomogeneous via $a \mapsto y a^{-1} x$.

## Motivation

[Homogeneity](homogeneous.md) provides an autohomeomorphism carrying $x$ to $y$; bihomogeneity asks for one that also carries $y$ back to $x$. Every space that [admits a topological group structure](../theorems/admits-topological-group-structure-implies-bihomogeneous.md) is bihomogeneous, since $z \mapsto xz^{-1}y$ exchanges $x$ and $y$. The property is stronger than homogeneity: the [right order topology on the reals](../spaces/right-order-reals/index.md) is homogeneous but not bihomogeneous. It is weaker than admitting a group structure, as the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) shows.
