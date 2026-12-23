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

Having open homeomorphism orbits is a local form of [homogeneity](homogeneous.md): every point can be carried to all nearby points by global autohomeomorphisms, even if the space as a whole has several orbits. A [connected](connected.md) space with open homeomorphism orbits is automatically homogeneous, since its clopen orbits cannot properly partition it. The property is useful when studying spaces that are locally alike around every point, such as manifolds with components of different dimensions.
