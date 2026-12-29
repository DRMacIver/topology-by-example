---
value: false
status: lean
lean: TopologyByExample.SeifertTorus.no_fixed
---
Write $e_0$ for the zeroth coordinate vector and put
$$
w=(1/7,\ldots,1/7)-e_0\in V.
$$
For every coordinate permutation $\sigma$,
$w-\sigma w=e_{\sigma 0}-e_0$ belongs to $L$. Thus
$(u,v)\mapsto(u,v+w)$ carries equivalent points to equivalent points.
It induces a homeomorphism of $X$, with inverse induced by translation
by $-w$.

If it fixed $q(u,v)$, some $(\ell,g)$ would satisfy
$(gu,\ell+\rho(g)v)=(u,v+w)$. Freeness of the covering action
gives $g=1$ and then $\ell=w$, impossible since $w$ is not integral.
$\blacksquare$
