---
name: Finiteness of the fundamental group of the 93-point presentation space
origin: here
literature_search: Searches for the two relators and a check of published enumerations of short balanced presentations of perfect groups found no classification of this particular presentation.
status: open
properties: [finite-fundamental-group]
cells:
  - {space: finite-presentation-22851dff, property: finite-fundamental-group}
notes: [notes/finite-spaces-study/pending-pool-resolution.md]
lean:
  - declaration: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpacePi1
    statement: The fundamental group at the chosen basepoint is isomorphic to the group with the displayed presentation.
---
## Statement

Determine whether the [93-point presentation space](../spaces/finite-presentation-22851dff/index.md) has finite fundamental group.

## What is known

Write $A=a^{-1}$ and $B=b^{-1}$. The fundamental group has presentation
$$\langle a,b \mid AbbAbAABBA,\ AAAbbABAbaB \rangle.$$
If the group is finite and [torsion-free](finite-presentation-22851dff-fundamental-group-torsion.md), it is trivial.
