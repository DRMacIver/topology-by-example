---
value: true
status: lean
lean: TopologyByExample.ThreePointPairs.dimension
---
In a finite open cover retain one member for each of $c,p,q$.
These leave at most a countable subset $F$ of $X$ uncovered.
The metrizable space $X$ is normal, so the traces $U_i$ of the
cover have a closed shrinking $K_i$ still covering $X$. Take
continuous functions $g_i$ vanishing on $K_i$ and equal to one
off $U_i$. Choose $t_i\in(0,1)$ outside $g_i(F)$. The open sets
$$
\{g_i<t_i\}\cap\bigcap_{j<i}\{g_j>t_j\}
$$
are pairwise disjoint and cover $F$ by the first index below its
threshold. Keep each retained member unchanged and replace every
other member by its displayed open subset. This shrinking covers
the space and has multiplicity at most four. $\blacksquare$
