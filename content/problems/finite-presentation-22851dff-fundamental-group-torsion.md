---
name: Torsion in the fundamental group of the 93-point presentation space
origin: here
literature_search: Searches for the two relators and a check of published enumerations of short balanced presentations of perfect groups found no classification of this particular presentation.
status: open
properties: [torsion-free-fundamental-group]
cells:
  - {space: finite-presentation-22851dff, property: torsion-free-fundamental-group}
notes: [notes/finite-spaces-study/pending-pool-resolution.md]
lean:
  - declaration: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
    statement: The fundamental group at the chosen basepoint is isomorphic to the group with the displayed presentation.
---
## Statement

Determine whether the fundamental group of the [93-point presentation space](../spaces/finite-presentation-22851dff/index.md) has a nonidentity element of finite order.

## What is known

Write $A=a^{-1}$ and $B=b^{-1}$. The fundamental group has presentation
$$\langle a,b \mid AbbAbAABBA,\ AAAbbABAbaB \rangle.$$
If the group is [finite](finite-presentation-22851dff-fundamental-group-finiteness.md) and torsion-free, it is trivial.
