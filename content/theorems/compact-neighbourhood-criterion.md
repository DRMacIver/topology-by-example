---
name: 'Compact neighbourhoods in a subspace'
kind: general
concerns: {properties: [locally-compact]}
status: lean
lean: TopologyByExample.exists_compact_mem_nhds_subtype_iff
---
## Statement

Let $S$ be a subspace of a locally compact Hausdorff space $X$.
A point $a\in S$ has a compact neighbourhood in $S$ if and only if
$$
a\notin\overline{\overline S\setminus S},
$$
where both closures are taken in $X$.

## Proof

*Necessity.* Take a compact neighbourhood $K$ of $a$ in $S$ and
an open neighbourhood $U$ of $a$ in $X$ with $U\cap S\subseteq K$.
Since $K$ is closed in $X$, $U\cap\overline S\subseteq K\subseteq S$.

*Sufficiency.* Choose a compact neighbourhood $L$ in $X$ disjoint
from $\overline S\setminus S$. Then $L\cap S=L\cap\overline S$ is
compact and is a neighbourhood in $S$. $\blacksquare$
