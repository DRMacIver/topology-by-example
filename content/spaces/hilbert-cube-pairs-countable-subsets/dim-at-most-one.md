---
value: true
status: lean
lean: TopologyByExample.AnchoredPairs.dimension
---
In a finite open cover retain [one member](countably-metacompact.md)
$U$ covering all the added points. Choose a countable dense subset
$D$ of $F=X\setminus U$, using second countability. Since $p_D\in U$,
the closure of $D$ is countable. Thus $F$ is countable.

In the normal space $X$ shrink the open traces $T_i$ of the cover
to a closed cover $K_i$. Choose continuous functions $g_i$ vanishing
on $K_i$ and equal to one outside $T_i$. For each $i$ take
$t_i\in(0,1)$ outside $g_i(F)$. The open sets
$$
\{g_i<t_i\}\cap\bigcap_{j<i}\{g_j>t_j\}
$$
are pairwise disjoint and cover $F$ by the first index below its
threshold. Replace all members other than the retained one by their
corresponding open subsets. The resulting cover has multiplicity
at most two. $\blacksquare$
