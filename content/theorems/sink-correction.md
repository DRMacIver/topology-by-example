---
name: Localising an isotopy at a sink while preserving the fixed set
kind: general
concerns:
  properties: [metrizable, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.FixedPointIndex.TorusTrick.sink_correction
---
## Statement

Let $X$ be a metric space, $e:\mathbb R^3\to X$ an open embedding
and $z=e(0)$. Use the maximum norm in $\mathbb R^3$ and let $B_r$
be the open ball of radius $r$ about zero. Suppose a homeomorphism
$f$ of $X$ satisfies
$$
 f(e(x))=e(x/2)\qquad(\|x\|\le r)
$$
for some $r>0$. Let $G_t$, $0\le t\le1$, be an isotopy from the
identity fixing $z$ at every time, with $G_1$ equal to the identity
on a neighbourhood of $z$.

There is an isotopy $D_t$ from the identity fixing the complement
of $e(B_r)$ and agreeing with $G_t$ on a common neighbourhood of
$z$ for every $t$, such that $D_1 f$ and $f$ have the same fixed set.

## Proof

Rescale the chart by $x\mapsto rx$, so $r=1$. By
[isotopy localisation](three-dimensional-isotopy-localization.md)
there is an isotopy $J_t$ supported in the coordinate ball agreeing
with $G_t$ near $z$ uniformly in $t$. Choose $\eta>0$ so that
$J_1$ fixes $e(B_\eta)$ pointwise.

Set $a=\min\{\eta/2,1\}$ and change each radius $s$ along its ray to
$$
 \rho_t(s)=\min\{s,\max\{a+as,2s-t\}\}.
$$
Each radius function is continuous and strictly increasing, fixes
$[0,a]$ and $[1,\infty)$, and never increases a radius. At $t=0$
it is the identity. The resulting radial maps form an isotopy,
since the continuous bijection on the product with the time interval
is the identity off a compact set. Transport this isotopy through
the chart and extend by the identity to obtain $A_t$.

Take $D_t=J_t A_t$. The fixed inner ball preserves the agreement
near $z$. For $s\le1/2$ we have $\rho_1(s)\le3a/2<\eta$. Thus
$J_1$ acts trivially after $A_1 f$ on $e(B_1)$. There the final
composition reduces every nonzero radius by at least a factor of
two and fixes $z$. Outside the ball $D_1$ fixes every point,
so by injectivity $D_1 f(x)=x$ is equivalent to $f(x)=x$.
$\blacksquare$
