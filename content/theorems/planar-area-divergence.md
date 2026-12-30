---
name: 'Divergence of normalised neighbourhood area for fixed-point-free continuous maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.area_diverges
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $K$
admits a continuous fixed-point-free self-map $f$. Then
$$
 \lim_{\delta\downarrow0}\frac{|U_\delta\setminus K|}{\delta}
 =+\infty,
$$
where $U_\delta$ denotes the open $\delta$-neighbourhood of $K$
and $|S|$ denotes planar area.

## Proof

Let $c,R$ be the constants in the
[area bound per scale](planar-area-per-scale.md). Given $M>0$,
choose $n\ge1$ with $cn\ge M$. Start with $r_{n-1}=R$ and work
backwards. Given $r_{i+1}$, choose $0<r_i\le r_{i+1}/2$ so that
$|x-y|<4r_i$ in $K$ implies $|f(x)-f(y)|\le r_{i+1}$. Uniform
continuity on $K$ permits this choice. Continue after $R$ by
taking $r_n$ larger than both $2R$ and $\operatorname{diam}K$
and doubling thereafter.

The resulting [controlled sequence](planar-area-per-scale.md)
works for every $0<\delta\le r_0$. The area divided by $\delta$
is at least $cn\ge M$ throughout that interval. $\blacksquare$
