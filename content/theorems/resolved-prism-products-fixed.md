---
name: 'Arbitrary products of resolved prisms have the fixed-point property'
kind: general
concerns:
  properties: [fixed-point-property, compact, t2]
status: lean
lean: TopologyByExample.LuzinResolution.fixed_product
---
## Statement

Every product of [resolved prisms](resolved-prism.md), of any
cardinality and with arbitrary choices of sites, has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

First, every cube $[0,1]^J$ has the fixed-point property. For a
continuous self-map and a finite set $F\subseteq J$, include the
finite subcube by setting all other coordinates to zero. Compose
this inclusion with the given map and then project to $F$. By
Brouwer's fixed-point theorem we can solve the fixed-point equations
in the coordinates in $F$ simultaneously. The individual equations
are closed conditions, so compactness gives a solution of them all.

The product of resolved prisms has
[arbitrarily close retractions onto cubes](resolved-prism-cubical-approximation.md).
Apply the [fixed-point approximation argument](fixed-points-via-approximation.md)
with $a$ the retraction into the cube and $b$ its inclusion.
$\blacksquare$
