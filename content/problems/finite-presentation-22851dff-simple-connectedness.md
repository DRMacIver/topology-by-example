---
name: Simple connectedness of the 93-point presentation space
origin: here
literature_search: Searches for the two relators and a check of published enumerations of short balanced presentations of perfect groups found no classification of this particular presentation.
status: open
properties: [simply-connected, abelian-fundamental-group]
cells:
  - {space: finite-presentation-22851dff, property: simply-connected}
  - {space: finite-presentation-22851dff, property: abelian-fundamental-group}
notes: [notes/finite-spaces-study/pending-pool-resolution.md]
lean:
  - declaration: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
    statement: The fundamental group at the chosen basepoint is isomorphic to the group with the displayed presentation.
  - declaration: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_abelian_iff_simplyConnected
    statement: The fundamental group at the chosen basepoint is abelian exactly when the space is simply connected.
---
## Statement

Determine whether the [93-point presentation space](../spaces/finite-presentation-22851dff/index.md) is simply connected, or equivalently whether its fundamental group is abelian.

## What is known

Write $A=a^{-1}$ and $B=b^{-1}$. The fundamental group has presentation
$$\langle a,b \mid AbbAbAABBA,\ AAAbbABAbaB \rangle.$$
The integer matrix of exponent sums of the two relators has determinant of absolute value $1$.
The group therefore has trivial abelianization. It is abelian exactly when it is trivial.
