---
name: 'One thin neighbourhood contains a family of discs for each controlled scale'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.layer_disc
---
## Statement

In the [disjoint regions construction](planar-disjoint-layers.md)
for a nonempty plane [continuum](../properties/continuum-space.md)
$K$, let $j$ and
$\rho$ be as there. Write $U_t$ for the open $t$-neighbourhood of $K$.
On the circle of radius $\rho$ about $p_j$ there is a point $v$ with
$$
 B(v,\eta)\subseteq A_j\cap(U_{3\eta}\setminus K).
$$

## Proof

Take $w$ on this circle in $E_{r_j}\cap\{g_j>0\}$. Its distance
from $K$ is at least $r_j\ge2\eta$. The
[radial test](planar-radial-test.md) also gives a point of $K$
on the circle. Follow a circular arc from $w$ to that point until
the distance from $K$ first reaches $2\eta$, say at $v$.

Every point of $B(v,\eta)$ has distance strictly between $\eta$
and $3\eta$ from $K$. The union of this disc and the initial arc
from $w$ to $v$ is connected, stays at least $\eta$ from $K$ and
lies in the open $\eta$-neighbourhood of the circle. By
[persistence of the signs](planar-disjoint-layers.md) the whole
union lies in $A_j$. $\blacksquare$
