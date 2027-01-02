---
name: 'Unbounded increasing functions on a prescribed infinite set'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Grid.often
---
## Statement

Let $\{f_i\mid i\in I\}$ be an
[unbounded family](bounding-dominating-splitting-numbers.md) of strictly
increasing functions $\mathbb N\to\mathbb N$. For every infinite
$S\subseteq\mathbb N$ and every $g:\mathbb N\to\mathbb N$ there is
an $i$ such that $g(n)\le f_i(n)$ for infinitely many $n\in S$.

## Proof

For each $n$ let $r(n)$ be the next member of $S$ after $n$.
If each $f_i$ lay strictly below $g$ eventually on $S$, then for each $i$
and all sufficiently large $n$ we would have
$$
f_i(n)\le f_i(r(n))<g(r(n)).
$$
This would make $g\circ r$ a common eventual bound. $\blacksquare$
