---
name: Diagonal selection along a right-separated sequence
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.FreeTower.diagonal
concerns:
  properties: [completely-normal, t1]
---
## Statement

Let $(p_n)$ and $(d_n)$ be sequences in a
[completely normal](../properties/completely-normal.md)
[$T_1$](../properties/t1.md) space. Suppose $p_n\in\overline{\{d_i:i\in\mathbb N\}}$
for each $n$ and that $(p_n)$ is *right-separated*, meaning
$$
p_n\notin\overline{\{p_i:i>n\}}\qquad(n\in\mathbb N).
$$
Put $P=\{p_n:n\in\mathbb N\}$. There are distinct indices $j_n$ such that
every cluster point of $(d_{j_n})$ lies in $\overline P\setminus P$.
Here a cluster point sees infinitely many terms in every neighbourhood,
counted by index.

## Proof

The space is [normal](completely-normal-implies-normal.md). For each $n$
choose disjoint open sets $O_n,V_n$ containing $\{p_n\}$ and the closure
of the strict tail respectively. Put $T=\bigcap_n\overline{V_n}$. This
closed set misses $P$, since $O_n$ misses $\overline{V_n}$.

The sets $P$ and $T\setminus\overline P$ are separated. Indeed the latter
misses $\overline P$, and its closure lies in $T$. Complete normality
gives disjoint open neighbourhoods of the two sets. The neighbourhood $U$
of $P$ therefore satisfies
$\overline U\cap T\subseteq\overline P$.

Now choose
$$
d_{j_n}\in O_n\cap U\cap\bigcap_{i<n} V_i,
$$
an open neighbourhood of $p_n$. For $i<n$ the terms $d_{j_i}$ and $d_{j_n}$
lie in the disjoint sets $O_i$ and $V_i$, so the indices are distinct.
Every cluster point belongs to $\overline U$, and also to every
$\overline{V_i}$ because the sequence is eventually in $V_i$. It therefore
belongs to $\overline U\cap T\subseteq\overline P\setminus P$.
$\blacksquare$
