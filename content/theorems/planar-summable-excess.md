---
name: 'Summable ratios of squared scales to excess expansion'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.summable_excess
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and $f:K\to K$ a continuous map without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.

Take $r_i,e_i>0$ with $3r_{i+1}\le r_i$ for $i\ge0$. Suppose for all
sufficiently large $i$ that
$$
 |x-y|<r_i\quad\Longrightarrow\quad
 |f(x)-f(y)|\le |x-y|+e_i
 \qquad(x,y\in K).
$$
Then
$$
 \sum_{i\ge0}\frac{r_i^2}{e_i}<\infty.
$$

## Proof

*Separate areas.* Put $\delta_i=r_i/8$ and $b=\pi a/8$.
Write $U_t$ for the open $t$-neighbourhood of $K$ and set
$$
 V_i=|U_{3\delta_i}\setminus U_{\delta_i}|+b\delta_i,
$$
where $|B|$ denotes planar area. The regions measured here are
disjoint by $3\delta_{i+1}\le\delta_i$. Their union lies in a
bounded neighbourhood of $K$. Also $\sum_i\delta_i$ converges by
geometric comparison. Thus $\sum_i V_i<\infty$.

*An excess at each scale.* For all large $i$ we have
$4\delta_i\le R$ and $128V_i\le ab$. Fix such an index where
the error bound holds. Take
$$
 n=\left\lfloor V_i/(b\delta_i)\right\rfloor+1.
$$
Then $V_i<nb\delta_i\le V_i+b\delta_i\le2V_i$, whence
$64n\delta_i\le a$. If $ne_i\le\delta_i$, the
[additive error estimate](planar-additive-area.md) gives area
at least $nb\delta_i$ in $U_{3\delta_i}\setminus U_{\delta_i}$,
contrary to $nb\delta_i>V_i$. Hence
$$
 \frac{r_i^2}{e_i}<64n\delta_i\le\frac{128}{b}V_i.
$$
Summing proves the claim. $\blacksquare$
