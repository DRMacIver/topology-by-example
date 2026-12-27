---
name: 'Connected neighbourhoods on the base of a mapping cylinder'
kind: general
concerns: {properties: [locally-connected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.hasConnectedBasisAt_base_iff
---
## Statement

Let $A$ be the base of a [mapping cylinder](cylinder-deformation.md)
$X$. A point of $A$ has a connected neighbourhood basis in $X$
if and only if it has one in $A$.

## Proof

*From the base to the cylinder.* Apply the [deformation lemma](connected-basis-deformation.md)
to the projection, the inclusion and the slide fixing $A$.

*From the cylinder to the base.* Project a connected neighbourhood inside the inverse
image of any given open neighbourhood in $A$. The projection contains
the intersection of the connected neighbourhood with $A$. $\blacksquare$
