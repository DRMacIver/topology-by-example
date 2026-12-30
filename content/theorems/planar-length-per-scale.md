---
name: 'Every controlled scale forces length on an enclosing frontier'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.perimeter_per_scale
---
## Statement

Suppose a nonempty plane [continuum](../properties/continuum-space.md)
$K$ with [connected](../properties/connected.md) complement admits a
continuous fixed-point-free self-map $f$. Put
$U_t=\{z:\operatorname{dist}(z,K)<t\}$ and write $\mathcal H^1$ for
one-dimensional Hausdorff measure.

There are $c,R>0$ such that for every
[controlled sequence](planar-area-per-scale.md) $(r_i)$ and every
$n$ with $r_i\le R$ for $i<n$, each bounded open set $V$ satisfying
$$
 K\subseteq V,\qquad \partial V\subseteq U_{r_0}
$$
has $\mathcal H^1(\partial V)\ge cn$. No boundary regularity or
connectedness of $V$ is required.

## Proof

Take $a,R_0$ from the [displacement estimate](planar-displacement-scale.md)
and set $R=R_0/2$. Suppose $n>0$. By compactness choose $\eta>0$
with $2\eta\le r_0$ and $U_\eta\subseteq V$. As in the
[area estimate](planar-area-per-scale.md), use the radial tests
at $r=r_j$, $t=2r_j$, $b=r_{j+1}$ to construct the
[disjoint regions](planar-disjoint-layers.md) $A_j$ for $j<n$.

*Reaching the frontier.* For $j<n$, the exterior $E_{r_j}$ is
connected, unbounded and disjoint from $\partial V$, since the
latter lies in $U_{r_j}$. Hence $E_{r_j}$ lies outside $V$.
At every nonexcluded radius $\rho\in[2a,3a]$ the
[radial test](planar-radial-test.md) gives on the circle about $p_j$
both a point $w\in E_{r_j}$ with $g_j(w)>0$ and a point of $K$.

Follow the circle from $w$ to this point of $K\subseteq V$. Stop
at the first point of $\overline V$. The initial arc stays outside
$V$, hence at distance at least $\eta$ from $K$. Its endpoint is
in $\partial V$ and belongs to $A_j$ by
[persistence of the signs](planar-disjoint-layers.md).

*Measuring the contribution.* As in the
[area estimate](planar-area-per-scale.md), the omitted radii
have total length at most $a/2$. The map $z\mapsto|z-p_j|$ sends
$A_j\cap\partial V$ onto a set containing every remaining radius.
It is $1$-Lipschitz and so does not increase Hausdorff length,
by applying it to covers in the definition of $\mathcal H^1$.
On the real line this measure agrees with ordinary length.
Consequently $\mathcal H^1(A_j\cap\partial V)\ge a/2$.
Adding over the disjoint Borel sets gives the result with $c=a/2$.
For $n=0$ it follows from nonnegativity. $\blacksquare$
