---
name: The core inclusion and projection induce inverse maps on homology
status: lean
lean: TopologyByExample.SpokedCircle.singularHomologyMap_inverses
order: 7
---
## Statement

For every commutative ring $R$ and every $n\ge 0$, the maps

$$
j_*\colon H_n(A;R)\to H_n(X;R),\qquad
\pi_*\colon H_n(X;R)\to H_n(A;R)
$$

on [singular homology](../../../glossary/singular-homology.md) are
inverses.

## Proof

Since $\pi\circ j$ is the identity, $\pi_*j_*$ is the identity.
For the other composite consider the families of functions
$R_t$ and $j\circ\pi\circ R_t$ from the
[radial contraction](radial-contraction.md). Every standard simplex
is locally connected, since intersections with balls are convex.
Thus after precomposition by a singular simplex both families are
continuous in the time and simplex variables jointly.

At $t=0$ the two functions agree because $R_0$ has image in the core.
At $t=1$ they are the identity and $j\circ\pi$. By
[homotopy invariance on prisms over singular simplices](../../../theorems/homotopy-on-singular-simplices.md),
both induce the map on homology given by their common initial function.
Thus $j_*\pi_*$ too is the identity. $\blacksquare$
