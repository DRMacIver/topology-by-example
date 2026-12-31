---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_finiteDimensionalSpace
---
Fix $n\in\mathbb N$. Group the [colour classes $P_i$](results/layers.md)
according to the residue of $i$ modulo $n+2$. Let $Q_j$ be the union
for residue $j$. Since $P$ is [closed and discrete](results/closed-layers.md),
each $W_j=X\setminus(P\setminus Q_j)$ is open. These $n+2$ sets cover $X$.

In any open shrinking $(V_j)$ still covering $X$, we must have
$Q_j\subseteq V_j$, since no other $W_l$ covers any of $Q_j$.
Apply the [intersection property](results/layers.md) with
$U_i=V_{i\bmod(n+2)}$. There is a point belonging to all $n+2$
sets $V_j$, so the [covering dimension](../../properties/finite-dimensional.md)
exceeds $n$. $\blacksquare$
