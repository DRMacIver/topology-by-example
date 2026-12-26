---
name: 'Separating closed sets by a partitioner'
order: 4
status: lean
lean: TopologyByExample.PsiPartitions.Data.exists_clopen
---
## Statement

Let $F,G$ be disjoint closed sets in $\Psi(\mathcal A)$ and suppose
that the set $\{i:p_i\in F\}$ has a partitioner. There is a clopen
set $H$ containing $F$, disjoint from $G$ and containing exactly
the tips in $F$.

## Proof

Take a partitioner $Z$ and set $H=F\cup(Z\setminus G)$. The tips
of $H$ are precisely those of $F$. At each such tip $p_i$, the
trace $A_i$ is almost contained in $Z$ and meets $G$ in a finite
set, since $G$ is closed. Thus $H$ is a neighbourhood of $p_i$.
At every other tip $p_j$, the trace $A_j$ meets $Z$ in a finite
set, and it also meets $F$ in a finite set by closedness.
Hence $H^c$ is a neighbourhood of $p_j$. All remaining points
are isolated. $\blacksquare$
