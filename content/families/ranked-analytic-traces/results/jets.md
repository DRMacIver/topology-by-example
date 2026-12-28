---
name: 'Successive divided differences'
order: 43
status: lean
lean: TopologyByExample.RankedTrace.Motion.seriesAt_injective
---
## Statement

For an analytic diffeomorphism $g$ and a centre $t$, put $J_0(g,t,u)=g(u)$
and define
$$
 J_{k+1}(g,t,u)=\frac{J_k(g,t,u)-J_k(g,t,t)}{u-t}
$$
with the derivative at $u=t$. The list $J_k(g,t,t)$ determines $g$.

## Proof

Each divided difference is analytic, including at the centre by
removing the constant term of a power series. If $g,h$ have equal
coefficients at $t$ below order $k$, repeated substitution gives
$$
 g(u)-h(u)=(u-t)^k\bigl(J_k(g,t,u)-J_k(h,t,u)\bigr).
$$
If $g\ne h$, analyticity and the identity theorem give a finite order
$k$ of vanishing at $t$, possibly zero. Dividing by $(u-t)^k$ would
give a nonzero limit as $u\to t$, impossible if the coefficients agree
also at $k$. $\blacksquare$
