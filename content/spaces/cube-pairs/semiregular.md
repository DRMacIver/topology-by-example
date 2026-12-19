---
value: true
status: lean
lean: instance
---
*Regular open sets.* Let $V$ be clopen in $C$ and $p\notin[V]$.
Choose $y\in P(p)\setminus V$. Every neighbourhood of $p$
contains $(y,\ast)$. This point has the neighbourhood
$[C\setminus V]$ disjoint from $[V]$, so it lies outside
$\overline{[V]}$. Thus $p$ is outside
$\operatorname{int}\overline{[V]}$. Since $[V]$ is open, it
equals the interior of its closure.

*Basis.* Let $p\in[W]$ where $W$ is open in $C$.
For each $y\in P(p)$ choose a clopen cylinder containing $y$
and contained in $W$, using the product topology.
Their finite union $V$ is clopen and satisfies
$p\in[V]\subseteq[W]$. $\blacksquare$
