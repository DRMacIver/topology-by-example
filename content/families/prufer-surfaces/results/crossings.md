---
name: 'Crossings of two families of rays'
order: 7
status: lean
lean: TopologyByExample.Pruefer.countable_crossings
---
## Statement

If $U,V$ are disjoint open subsets of $P_A$ and $s>0$, then only
countably many $a\in A$ satisfy $[a,0]\in U$ and $[a,s]\in V$.

## Proof

For each such $a$ choose $n$ so that
$$
(a,y)\in U,\qquad(a+sy,y)\in V
\quad\text{whenever}\quad 0<y<1/(n+1).
$$
This is possible by convergence along the two rays. For each fixed
$n$ the intervals $(a,a+s/(n+1))$ corresponding to this choice are
pairwise disjoint. If the intervals for $a<b$ met, then
$y=(b-a)/s$ would give $(b,y)=(a+sy,y)\in U\cap V$.

Choose a rational in each interval. This assigns to each $a$ a
distinct pair consisting of a natural number and a rational. $\blacksquare$
