---
value: true
status: lean
lean: TopologyByExample.ErdosSpace.stronglyTwoHomogeneousSpace
---
## Proof

Translations preserve the space, so it suffices to carry any nonzero vector
$x$ to any other nonzero vector $y$ while fixing zero.

If $x_i$ and $y_i$ are both nonzero, use the continuous linear map
$$
z \longmapsto z+\frac{z_i}{x_i}(y-x).
$$
The coefficient is rational and each coordinate projection is continuous
in the norm topology. Interchanging $x$ and $y$ in the formula gives
the inverse.

If no such coordinate exists, $x+y$ shares a nonzero coordinate with
each of $x$ and $y$. Apply the construction twice, first taking $x$ to
$x+y$ and then $x+y$ to $y$. $\blacksquare$
