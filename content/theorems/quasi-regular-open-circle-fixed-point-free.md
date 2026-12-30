---
name: 'An open circle in a quasi-regular space gives a fixed-point-free map'
kind: general
concerns:
  properties: [quasi-regular, fixed-point-property]
status: lean
lean: TopologyByExample.HalfLineBridges.SmallArcs.no_fixed_point
---
## Statement

If a [quasi-regular](../properties/quasi-regular.md) space $Y$ has
an open subspace homeomorphic to a circle, then $Y$ does not have the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Represent the circle as $\mathbb R/2\mathbb Z$. The interval
$(-1,1)$ then parametrises an open subset of $Y$. By quasi-regularity
there is a nonempty open subset $V$ whose closure in $Y$ lies in
that interval. Take a nondegenerate closed interval $[a,b]$ inside
$V$. Its image is closed in $Y$ since it is compact within the open
circle and its closure cannot leave the circle.

Fix $c\in(a,b)$. On $[a,b]$ let the map run once round the circle
from $c$ to $c+2$ at constant speed in the chosen coordinates.
Outside $(a,b)$ send everything to $c$. These prescriptions agree
on their common endpoints, and both domains are closed, so they give
a continuous self-map.

On $[a,b]$, the lifted image coordinate minus the original coordinate
is affine with values $c-a$ and $c+2-b$ at the endpoints. Both values
belong to $(0,2)$, so the difference cannot be a multiple of $2$
anywhere in the interval. All other points go to $c$ and hence are
also moved. $\blacksquare$
