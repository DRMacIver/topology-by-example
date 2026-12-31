---
name: 'Disjoint regions detected by the first positive sign at successive scales'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.layer_mem
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md).
Write $E_t$
for the [exterior](planar-exterior-component.md) of its open
$t$-neighbourhood. Take $0<\eta\le a$, a nondecreasing sequence
$(r_i)$ with $2\eta\le r_0$, and an index $j$ with $r_j\le1$.
For each $i\le j$ suppose $p_i\in K$ and
$g_i:\mathbb C\to\mathbb R$ is continuous and satisfies the
[radial test conditions](planar-radial-test.md) with
$r=r_i$ and $b=r_{i+1}$.

Form the open regions
$$
 A_i=\{g_i>0\}\cap\bigcap_{k<i}\{g_k<0\}.
$$
Omit from $[2a,3a]$ the open intervals of radius $2r_{i+1}$ about
$|p_i-p_j|$ for $i<j$.

For any remaining $\rho$, let $S$ be the circle about $p_j$ of
radius $\rho$. Suppose $w\in E_{r_j}$ and $g_j(w)>0$. Every
connected set containing $w$, at distance at least $\eta$
from $K$ and contained in the open $\eta$-neighbourhood of $S$,
lies in $A_j$.

## Proof

Since $r_{i+1}\le r_j\le1$ for $i<j$,
each earlier test is negative at $w$. At any point $z$ of the
connected set,
$$
 |z-p_j|>\rho-\eta\ge a.
$$
For each $i<j$ the reverse triangle inequality puts all points
of $S$ at distance at least $2r_{i+1}$ from $p_i$. Hence
$|z-p_i|>2r_{i+1}-\eta\ge r_{i+1}$. The nonvanishing condition for
each test now prevents a change of sign anywhere on the connected
set. Thus it lies in $A_j$. The regions are open by continuity.
Two different regions prescribe opposite signs at the earlier
index, so they are disjoint. $\blacksquare$
