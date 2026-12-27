---
name: 'Order of the first differing indices'
order: 2
status: lean
lean: TopologyByExample.RankedTrace.order
---
## Statement

Suppose $x,y\in K$ and $f$ is differentiable at $x$ with $f(x)=y$.
Take sufficiently close neighbours $x',y'\in K$ of $x,y$ respectively
with $f(x')=y'$, $x'\ne x$ and $y'\ne y$. The first differing indicator
for $x',x$ has index at most that for $y',y$.

## Proof

Write $n,m$ for the two indices. The [spacing estimate](code.md)
makes both arbitrarily large as the neighbours approach $x,y$.
Differentiability bounds $|y'-y|/|x'-x|$ above.
If $n>m$, the reciprocal is at most $4q_{m+1}/q_m$.
This tends to zero, which gives the contradiction. $\blacksquare$
