---
name: Interchanging points in one orbit of a regular analytic countable dense homogeneous space
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.swap
---
## Statement

In a regular [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space which is a continuous image of a Polish space, any two points
in the same homeomorphism orbit can be interchanged by a homeomorphism.

## Proof

For distinct $x,y$ apply the [ordered pair criterion](analytic-cdh-ordered-pairs.md)
to $(x,y)$ and $(y,x)$. A motion from $x$ to $y$ gives the reverse
motion by inversion, and belonging to one component is symmetric.
For equal points use the identity. $\blacksquare$
