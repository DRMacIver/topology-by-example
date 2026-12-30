---
name: 'A lower bound on collar area times excess image distance'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.excess_product
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous without fixed points. Write $A(r)$ for the
area of the open $r$-neighbourhood of $K$ outside $K$.

There are $c,\varepsilon>0$ such that for every $0<r\le\varepsilon$
some $x,y\in K$ with $|x-y|<r$ satisfy
$$
 c r^2 < A(r)\bigl(|f(x)-f(y)|-|x-y|\bigr).
$$

## Proof

Use [displacement data](planar-displacement-scale.md) with scales
$a,R$ and put $b=\pi a/8$. Write $\delta=r/8$ and $V=A(3\delta)$.
For all sufficiently small $r>0$,
$$
 4\delta\le R,\qquad b\delta\le V,\qquad 128V\le ab.
$$
The second inequality follows from
[divergence of normalised area](planar-area-divergence.md). The
third follows from continuity of area from above, since the
neighbourhoods decrease to the compact set $K$ and are bounded
for bounded radii.

Take one more step than the area permits by setting
$$
 n=\left\lfloor\frac{V}{b\delta}\right\rfloor+1,
 \qquad e=\frac{b\delta^2}{2V}.
$$
Then $V<nb\delta\le V+b\delta\le2V$, so $ne\le\delta$ and
$64n\delta\le128V/b\le a$. If every pair at distance below $r$
satisfied $|f(x)-f(y)|\le|x-y|+e$, the
[additive error estimate](planar-additive-area.md) would give
$V\ge |U_{3\delta}\setminus U_\delta|\ge nb\delta$ with
$U_t$ the open $t$-neighbourhood of $K$, a contradiction.
For a pair violating this bound,
$$
 A(r)\bigl(|f(x)-f(y)|-|x-y|\bigr)
   >Ve=b\delta^2/2=br^2/128.
$$
Take $c=b/128$. $\blacksquare$
