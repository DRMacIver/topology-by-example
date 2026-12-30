---
name: 'Double logarithmic area and length bounds for Hölder maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.log_log_growth
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $f:K\to K$ has
no fixed point and satisfies
$$
 |f(x)-f(y)|\le C|x-y|^p\qquad(x,y\in K)
$$
for some $C\ge0$ and $p>0$. Such a map is called *Hölder* with
exponent $p$. Write $U_\delta$ for the open
$\delta$-neighbourhood of $K$, $|S|$ for area and $\mathcal H^1$
for one-dimensional Hausdorff measure. There are $c,\varepsilon>0$
such that for $0<\delta\le\varepsilon$,
$$
 |U_\delta\setminus K|\ge c\delta\log\log(1/\delta).
$$
For the same constants, every bounded open $V$ containing $K$ with
$\partial V\subseteq U_\delta$ satisfies
$$
 \mathcal H^1(\partial V)\ge c\log\log(1/\delta).
$$

## Proof

Take the smaller of the two upper scale bounds in the
[area](planar-area-per-scale.md) and
[length](planar-length-per-scale.md) estimates, calling it $R$.
Put $q=\max(2,2/p)$ and choose $A\ge1$ large enough that
$e^{-A}\le R$ and $e^A\ge\max(2,C4^p)$. The radii
$$
 s_i=\exp(-Aq^i)
$$
satisfy $2s_{i+1}\le s_i$ and $C(4s_{i+1})^p\le s_i$.
Indeed, writing $w=Aq^i$, both left sides are bounded by
$e^w e^{-2w}$, since $q\ge2$ and $pq\ge2$.

For $0<\delta\le s_0$, choose $m$ with $s_{m+1}<\delta\le s_m$.
In reverse order $s_m,\ldots,s_0$ give $m+1$ controlled scales
between $\delta$ and $R$. To continue the sequence beyond these
scales take a radius at least $2s_0$ and larger than
$\operatorname{diam}K$, then double at each step. Moreover,
$$
 \log\log(1/\delta)
 <\log A+(m+1)\log q
 \le(m+1)(\log A+\log q).
$$
Applying the two estimates to this sequence gives both inequalities
with a common positive constant. $\blacksquare$
