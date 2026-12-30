---
name: 'An additive error bound forces a lower collar area'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.additive_area
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
Take $\delta,e>0$ with $4\delta\le R$. Suppose
$$
 |x-y|<8\delta\quad\Longrightarrow\quad |f(x)-f(y)|\le |x-y|+e
 \qquad(x,y\in K).
$$
Then for every integer $n\ge0$ with $ne\le\delta$ and
$64n\delta\le a$,
$$
 |U_{3\delta}\setminus U_\delta|\ge n\pi a\delta/8,
$$
where $U_t$ is the open $t$-neighbourhood of $K$ and $|B|$
denotes planar area.

## Proof

Take $r_i=2\delta+ie$ and $t_i=r_i+e/2$. Then
$r_n\le3\delta$ and $r_i<t_i<r_{i+1}$. If $i<n$ and
$|x-y|<2t_i$ then $|x-y|<8\delta$, so
$$
 |f(x)-f(y)|\le |x-y|+e<2t_i+e=2r_{i+1}.
$$
Apply the [area estimate at closely spaced radii](planar-close-radii.md).
$\blacksquare$
