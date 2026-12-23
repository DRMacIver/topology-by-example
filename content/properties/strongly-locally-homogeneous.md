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

In a strongly locally homogeneous space a point can be moved within a small neighbourhood by an autohomeomorphism that fixes everything outside it. The [orbits are therefore open](../theorems/slh-implies-open-orbits.md), and a [connected](connected.md) space with the property is [homogeneous](homogeneous.md). The [real line](../spaces/real-line/index.md), the [circle](../spaces/circle/index.md) and the [Cantor set](../spaces/cantor-set/index.md) are examples. The [pseudo-arc](../spaces/pseudo-arc/index.md) is homogeneous but not strongly locally homogeneous.
