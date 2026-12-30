---
name: 'Contracting the positive-height part of a neighbourhood'
kind: general
concerns:
  properties: [contractible, locally-simply-connected]
status: lean
lean: TopologyByExample.LuzinResolution.neighbourhoods
---
## Statement

The [resolved prism](resolved-prism.md) $X_E$ has a basis of open
sets $U$ for which $U^+=U\cap\{v>0\}$ is
[contractible](../properties/contractible.md). No hypothesis on $E$
is needed.

## Proof

At positive height the projection has a continuous inverse.
At any ordinary point use the inverse image of an open box about
its projection. Its positive part projects to a convex set, so
lifted straight segments to any one point give the contraction.
There is such a point by
[moving a singleton](resolved-prism-moving-images.md) to positive
height.

At $p\in F_x$ put $w=z_x(p)$. Given $\varepsilon>0$, choose
$c\in(-1,1)$ with $|c-w|<\varepsilon$. Set

$$
b=\min\{\varepsilon/2,1\},\qquad
\rho=\min\{\varepsilon,b(1-|c|)/2\}.
$$

Use the open neighbourhood

$$
|t-x|<\rho,\qquad v<2b,\qquad |z_x-w|<\varepsilon.
$$

These form a neighbourhood basis as $\varepsilon$ tends to zero.
For each allowed $t$, take the point at level $b$ with displacement

$$
u_*(t)=c(b+|t-x|)-g_x(t).
$$

It exists since
$|u_*(t)|\le |c|b+2|t-x|\le b$ and its $z_x$ coordinate is $c$.
At fixed $t$ and positive height, the last inequality defining
the neighbourhood is equivalent to

$$
(w-\varepsilon)(v+|t-x|)<u+g_x(t)
<(w+\varepsilon)(v+|t-x|).
$$

These are linear inequalities in $u,v$. Interpolation to
$(u_*(t),b)$ stays in the neighbourhood. Once on this graph,
move $t$ linearly to $x$, following the graph. Both motions lift
continuously at positive height. $\blacksquare$
