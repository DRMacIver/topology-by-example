---
name: Finitely many indistinguishability classes in each orbit of an Artinian space
kind: general
concerns:
  properties: [artinian, finitely-many-orbits]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_orbit_nhds
---
## Statement

In an [Artinian space](../properties/artinian.md), each
[homeomorphism orbit](../properties/finitely-many-orbits.md) meets only
finitely many classes of topologically indistinguishable points.

## Proof

In an orbit $O$, choose a
[finite cofinal set](artinian-subsets-have-finite-cofinal-sets.md)
$F \subseteq O$. For each $x \in O$ there is a $y \in F$ with
$x \in \overline{\{y\}}$. Choose a homeomorphism $h$ carrying $x$ to $y$.
Writing $C = \overline{\{x\}}$, we have
$C \subseteq \overline{\{y\}} = h(C)$. Strict inclusion would give a
strictly increasing sequence of closed sets $C,h(C),h^2(C),\ldots$,
whose open complements have no minimal member. Thus $x$ and $y$ have
equal singleton closures and are topologically indistinguishable.
Every class meeting $O$ therefore meets $F$. $\blacksquare$
