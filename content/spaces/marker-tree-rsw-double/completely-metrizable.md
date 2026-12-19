---
value: true
status: lean
lean: TopologyByExample.MarkerRSW.MarkerDoubleRSW.isCompletelyMetrizableSpace
---
## Proof

The tree $W$ is a $G_\delta$ subset of the $\ell^1$ space $L$, as shown in the [proof that the corresponding rigid tree is completely metrizable](../marker-tree-rsw-rigid/completely-metrizable.md). Hence $W \times \{0, 1\}$ is $G_\delta$ in $L' = L \times \mathbb{R}$. The set $C = \{(u, t) \in L' \times \mathbb{R} : 0 \le t \le 1,\ \lVert u \rVert = t - t^2\}$ is closed and equals $F(L') \cup \{p\}$, and $F$ maps $L'$ homeomorphically onto the open subset $C \setminus \{p\}$ of $C$. So $X = F(W \times \{0, 1\}) \cup \{p\}$ is $G_\delta$ in the complete space $C$, and [a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md). $\blacksquare$
