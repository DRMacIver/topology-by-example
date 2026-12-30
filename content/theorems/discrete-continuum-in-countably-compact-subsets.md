---
name: A discrete set of size continuum in an infinite countably compact subset
kind: general
concerns:
  properties: [extremally-disconnected, t2, countably-compact, countable-spread]
status: lean
lean: TopologyByExample.ExtremalCompactness.discrete_family
---
## Statement

Let $K$ be an infinite [countably compact](../properties/countably-compact.md) subset
of an [extremally disconnected](../properties/extremally-disconnected.md) Hausdorff
space $X$. There is a sequence $(x_n)$ in $K$ and, for each $s\subseteq\mathbb N$,
a point $p_s\in K\cap\overline{\{x_n:n\in\mathbb N\}}$ and a clopen set $V_s$
in $X$ such that $p_t\in V_s$ if and only if $s=t$.

## Proof

*Disjoint open sets.* Choose an accumulation point $a$ of $K$ in $K$ by
countable compactness. We choose points $x_n\in K$ in pairwise disjoint open
sets $U_n$ of $X$, keeping $a$ outside every $\overline{U_n}$. At step $n$,
the complement of the finitely many previous closures is an open neighbourhood
$W$ of $a$. Choose $x_n\in W\cap K$ distinct from $a$. Intersect an open
neighbourhood of $x_n$ disjoint from a neighbourhood of $a$ with $W$ to get $U_n$.

*Branches.* Code each pair $(n,F)$ with $F\subseteq\{0,\ldots,n-1\}$ by a
distinct natural number. Let $r_s(n)$ be the code of $(n,s\cap\{0,\ldots,n-1\})$.
For $s\ne t$, once $n$ exceeds an index where they differ, $r_t(n)$ differs
from every $r_s(m)$.

*Isolating clopens.* Let $p_s\in K$ be a cluster point of $(x_{r_s(n)})_n$,
again by countable compactness. It belongs to the closure of the original
sequence. Put
$$
V_s=\overline{\bigcup_n U_{r_s(n)}}.
$$
This set is clopen by extremal disconnectedness and contains $p_s$.
For $t\ne s$, all sufficiently late terms $x_{r_t(n)}$ have an open
neighbourhood $U_{r_t(n)}$ disjoint from the union defining $V_s$.
They lie in the closed set $X\setminus V_s$, as does $p_t$. $\blacksquare$
