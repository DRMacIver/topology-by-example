---
value: false
status: lean
lean: TopologyByExample.DuncanSpace.not_sigmaCompactSpace
---
Suppose $X=\bigcup_n C_n$, where each $C_n$ is compact. Its $n$th coordinate
projection is finite; choose a bound $b_n$ for that projection. Recursively
choose a strictly increasing sequence $x$ with
$$x_n\geq(n+1)^2\quad\text{and}\quad x_n>b_n.$$
It has [density zero](results/quadratic-density-zero.md), so belongs to $X$.
But its $n$th coordinate excludes it from $C_n$ for every $n$, contradicting
the cover. $\blacksquare$
