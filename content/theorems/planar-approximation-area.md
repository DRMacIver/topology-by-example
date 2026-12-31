---
name: 'Approximating a plane frontier by finitely many connected sets'
kind: general
concerns:
  properties: [connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.area_of_approximation
---
## Statement

Let $K\subseteq\mathbb C$, $\delta>0$ and let $S_1,\ldots,S_n$ be
compact [connected](../properties/connected.md) sets of finite
one-dimensional Hausdorff measure. Empty sets are allowed. Write
$\ell(S)$ for this measure, $|S|$ for planar area and $U_r(S)$ for
the open $r$-neighbourhood of $S$.

If $\partial K\subseteq\bigcup_i U_\delta(S_i)$, then
$$
 |U_\delta(K)\setminus K|\le
 16\pi\delta\sum_i\max\{\delta,\ell(S_i)\}.
$$

## Proof

For each $z\in U_\delta(K)\setminus K$ the connected ball
$B(z,\delta)$ meets both $K$ and its complement, so it meets
$\partial K$. Thus $z\in U_{2\delta}(S_i)$ for some $i$.

Fix one of the sets $S=S_i$. By compactness there is a maximal
finite set $F\subseteq S$ with mutual distances at least $2\delta$.
Indeed, a finite cover by $\delta$-balls bounds its possible size.
The open $2\delta$-balls about $F$ cover $S$, so the $4\delta$-balls
about $F$ cover $U_{2\delta}(S)$.

If $F$ has at least two points, each $x\in F$ has some $y\in F$
at distance at least $2\delta$. By connectedness, distance to $x$
maps $S\cap B(x,\delta)$ onto $[0,\delta)$. This map is
$1$-Lipschitz, so the length of this part of $S$ is at least
$\delta$. Indeed a $1$-Lipschitz map cannot increase the diameters
in the covers defining Hausdorff measure. The open $\delta$-balls
are disjoint, so $\delta\,\#F\le\ell(S)$.

Including the cases of zero or one point gives
$\delta\,\#F\le\max\{\delta,\ell(S)\}$. The $4\delta$-balls now
give
$$
 |U_{2\delta}(S)|\le16\pi\delta^2\,\#F
       \le16\pi\delta\max\{\delta,\ell(S)\}.
$$
Summing over $i$ gives the bound. $\blacksquare$
