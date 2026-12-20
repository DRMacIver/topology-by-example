---
value: true
status: lean
lean: TopologyByExample.MarkedSheets.MarkerTripleRSW.isCompletelyMetrizableSpace
---
## Proof

The [construction of the rigid example](../marker-tree-rsw-rigid/completely-metrizable.md) gives $W$ as a $G_\delta$ in $L$. Hence $W\times\{0,1/3,2/3\}$ is a $G_\delta$ in $L\times\mathbb R$. The set
$$
 C=\{(u,t):0\le t\le 1,\ \lVert u\rVert=t-t^2\}
$$
is closed in the complete normed ambient space. On $C\setminus\{p\}$ the map $(u,t)\mapsto t^{-2}u$ is continuous. The inverse image of the preceding $G_\delta$ under this map is precisely $X\setminus\{p\}$, because the norm equation forces $t=(1+\lVert t^{-2}u\rVert)^{-1}$. This inverse image is $G_\delta$ in $C$, as $C\setminus\{p\}$ is open. Adjoining the singleton $\{p\}$ preserves the $G_\delta$ property by finite union. Now [a $G_\delta$ subspace of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md). $\blacksquare$
