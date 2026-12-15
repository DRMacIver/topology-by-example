---
name: Regularising a scalar function along a line
kind: general
concerns: {properties: [real-tvs-topology, strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.RealVectorTopologySpace.regularize
---
## Statement

Let $v$ belong to a [real topological vector space](../properties/real-tvs-topology.md)
$E$ and let $g:E\to[0,1]$ be continuous. There exists a continuous
$f:E\to\mathbb R$ satisfying
$$
|f(x-tv)-f(x-sv)|\le |t-s|/2
$$
for all $x\in E$ and all $t,s\in\mathbb R$. We can arrange that
$f(x)=1$ wherever $g(x)=1$, and $f(x)=0$ whenever $g$ vanishes
on the segment $x+[-2,2]v$.

## Proof

Put
$$
f(x)=\sup_{t\in\mathbb R}\left(g(x+tv)-|t|/2\right).
$$
The term at $t=0$ is nonnegative and the terms for $|t|>2$
are negative. Hence this supremum is the maximum of a continuous
function over the fixed compact interval $[-2,2]$, so depends
continuously on $x$. The claims about values $0$ and $1$ follow
from this formula and $0\le g\le1$.

For the estimate, write
$$
f(x-tv)=\sup_{r\in\mathbb R}\left(g(x+rv)-|r+t|/2\right).
$$
Replacing $t$ by $s$ changes each term by at most $|t-s|/2$,
so the same bound holds for the suprema. $\blacksquare$
