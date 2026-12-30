---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_countablyMetacompactSpace
---
Partition the [closed discrete set $P$](results/closed-layers.md)
into the [colour classes $P_i$](results/layers.md). Put
$W_i=X\setminus(P\setminus P_i)$. These sets form a countable
open cover since every subset of $P$ is closed in $X$.

If a point-finite open cover refined this one, assign each member
to an index $i$ for which it lies inside $W_i$. The union $U_i$
of the members assigned to $i$ contains $P_i$, since each point
there belongs only to $W_i$ in the original cover. By the
[intersection property](results/layers.md) a point belongs to every
$U_i$. It then belongs to infinitely many different members of the
refinement, a contradiction. $\blacksquare$
