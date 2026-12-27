---
name: Uniform limits of successive compositions near the identity
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.exists_composition_tails
---
## Statement

Let $X$ be compact metric. Give $C(X,X)$ the uniform metric $d$ and
write $e$ for the identity. Let $(r_n)$ be a sequence of nonnegative
real numbers tending to zero and let $f_n\in C(X,X)$ satisfy
$d(f_n,e)\le r_n-r_{n+1}$.

Then there are maps $g_n\in C(X,X)$ with
$$
g_n=g_{n+1}\circ f_n,\qquad d(g_n,e)\le r_n,\qquad
d(g_n,f_n)\le r_{n+1}.
$$

## Proof

Starting at each $n$, take $p_{n,0}=e$ and
$p_{n,k+1}=f_{n+k}\circ p_{n,k}$. Postcomposition by $f_{n+k}$
changes any map by at most $d(f_{n+k},e)$. Summing these bounds gives
$$
d(p_{n,k},p_{n,j})\le r_{n+k}-r_{n+j}\qquad(k\le j).
$$
Thus $p_{n,k}$ converges uniformly to a continuous map $g_n$ as
$k\to\infty$. Taking $j\to\infty$ with $k=0,1$ gives the estimates.
Passing to the limit in $p_{n,k+1}=p_{n+1,k}\circ f_n$ gives the
factorisation. $\blacksquare$
