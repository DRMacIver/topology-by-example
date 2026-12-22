---
name: Strongly locally homogeneous
aliases: [SLH, representable]
role: secondary
lean: TopologyByExample.StronglyLocallyHomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff
forms:
  adjective: strongly locally homogeneous
  predicate: is strongly locally homogeneous
  negation: is not strongly locally homogeneous
  plural: are strongly locally homogeneous
  plural_negation: are not strongly locally homogeneous
---
## Definition

A space $X$ is **strongly locally homogeneous** if it has a base of open sets
$U$ such that for every pair of points $x, y \in U$, there exists an
autohomeomorphism $h \colon X \to X$ satisfying $h(x) = y$ and $h(z) = z$ for
all $z \in X \setminus U$.

Equivalently, every point in an open set $W$ has an open neighbourhood
$U \subseteq W$ on which the subgroup of autohomeomorphisms supported in $U$
acts transitively. Every [discrete](discrete.md) space is strongly locally
homogeneous, and every strongly locally homogeneous space has
[open homeomorphism orbits](open-orbits.md).

## Motivation

Strong local homogeneity captures spaces whose local symmetry is rich enough to move any point within a small neighbourhood without disturbing the rest of the space. Every [connected](connected.md) strongly locally homogeneous space is [homogeneous](homogeneous.md), and more generally the orbits of the homeomorphism group are always open. Topological manifolds, the Cantor space, and the Hilbert cube are strongly locally homogeneous, making the property a standard tool in studying homeomorphism groups and proving $n$-homogeneity.
