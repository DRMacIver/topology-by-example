---
name: Fine interval charts at points in different composants
kind: general
concerns: {properties: [compact, connected, metrizable]}
status: lean
lean: TopologyByExample.endpoint_charts
---
## Statement

Let $K$ be a nondegenerate compact connected metric space in which
any two intersecting subcontinua are nested. Suppose $K$ admits
arbitrarily fine finite open chain covers with disjoint closures
of nonadjacent links. Let $a,b$ lie in different
[composants](composants-dense.md) of $K$. Then $K$ admits
[fine charts](relative-interval-lift.md) at $a,b$.

## Proof

By Bing's two-endpoint theorem, for every $\varepsilon>0$ there
is a finite open chain $U_0,\dots,U_m$ covering $K$, with $m\ge1$
and mesh less than $\varepsilon$, in which $a$ lies only in $U_0$
and $b$ only in $U_m$. The hypotheses for this theorem are precisely
chainability, hereditary indecomposability and the absence of a proper
subcontinuum containing both points. The nesting assumption gives
hereditary indecomposability since two proper subcontinua covering a
continuum would intersect and neither could contain the other.

Take a partition of unity $\lambda_i$ subordinate to the cover and put
$$
u(x)=\frac1m\sum_{i=0}^m i\lambda_i(x).
$$
Then $u(a)=0$ and $u(b)=1$, so $u$ is onto. At any point only
consecutive indices can have positive weights. Thus if $mu(x)$ is
an integer $i$, then $x\in U_i$, and if $i<mu(x)<i+1$, then
$x\in U_i\cap U_{i+1}$. Each fibre lies in a single link, giving
the required bound. $\blacksquare$
