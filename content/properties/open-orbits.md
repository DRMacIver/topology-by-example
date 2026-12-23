---
name: Open homeomorphism orbits
aliases: [open orbits, locally homogeneous orbits]
role: secondary
lean: TopologyByExample.OpenOrbitsSpace X
lean_invariant: TopologyByExample.Homeomorph.openOrbitsSpace_iff
forms:
  noun: open homeomorphism orbits
  predicate: has open homeomorphism orbits
  negation: does not have open homeomorphism orbits
  plural: have open homeomorphism orbits
  plural_negation: do not have open homeomorphism orbits
---
## Definition

A space $X$ has **open homeomorphism orbits** if for every point $x \in X$, its
orbit $\{h(x) \mid h \in \mathrm{Homeo}(X)\}$ under the autohomeomorphism group
is an open subset of $X$.

Equivalently, every point $x \in X$ has an open neighbourhood all of whose points
are images of $x$ under autohomeomorphisms of $X$. Since the orbits partition $X$,
every orbit is then both open and closed.

## Motivation

Having open orbits is a local form of [homogeneity](../theorems/homogeneous-implies-open-orbits.md): every point can be carried to all sufficiently close points by autohomeomorphisms. The [disjoint sum of the real line and a point](../spaces/real-line-plus-point/index.md) has open orbits but is not homogeneous. For [connected](../theorems/open-orbits-connected-implies-homogeneous.md) spaces the two properties are equivalent, since distinct orbits are disjoint. Every [strongly locally homogeneous](../theorems/slh-implies-open-orbits.md) space has open orbits.
