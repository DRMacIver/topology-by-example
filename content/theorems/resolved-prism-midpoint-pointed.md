---
name: 'The midpoint section admits pointed contractions at every point'
kind: general
concerns:
  properties: [pointed-contractions, contractible, h-space]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.Pointed.contracts
---
## Statement

The [midpoint section](resolved-prism-midpoint-section.md) of any
[resolved prism](resolved-prism.md) admits a
[pointed contraction](../properties/pointed-contractions.md)
at each of its points.

## Proof

Fix a point $q=(t_0,u_0,v_0,\ldots)$ in the section.
Consider the region of points satisfying
$$
v\ge v_0,\qquad |t-t_0|\le 2v^2,\qquad |u-u_0|\le 2v^2.
$$
Within this region the base coordinates determine the topology.
Indeed the only issue is convergence to a point of height zero
at a site $x$. This forces $v_0=0$, $u_0=0$ and $t_0=x$.
At positive height the missing estimate is
$$
|z_x|\le\frac{|u|+|t-x|}{v}\le4v.
$$
At height zero the only possible point is $q$ itself, with $z_x=0$.

First [raise the section](resolved-prism-midpoint-motion.md)
into this region. Set
$$
R=\max\left(v_0,\sqrt{\max(|t-t_0|,|u-u_0|)/2}\right).
$$
This is at most one. At time $s\in[0,1]$ use the vertical motion at
time $s\sqrt R$, which replaces the height by $\max(v,s^2R)$.
This depends continuously on the point, lands in the region at
$s=1$ and never moves $q$.

Now let $w$ decrease from one to zero. Move a point of the region
by replacing its base coordinates by
$$
(t_0+w^2(t-t_0),\ u_0+w^2(u-u_0),\ v_0+w(v-v_0)).
$$
The new height is at least $v_0+w^2(v-v_0)$, so it bounds the
absolute value of the new $u$ coordinate. It is also at least $wv$,
which preserves both quadratic inequalities. The motion therefore
stays in the region and is continuous by the estimate above.
It fixes $q$ and ends at $q$. Concatenating the two motions gives
the pointed contraction.
$\blacksquare$
