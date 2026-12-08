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
