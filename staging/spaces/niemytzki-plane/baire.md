---
value: true
status: lean
lean: TopologyByExample.Niemytzki.baireSpace
---
Give the closed half-plane $N$ also the Euclidean topology. It is a closed subset of the
complete metric space $\mathbb{R}^2$, so it is completely metrizable, and hence a Baire space, since
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
The topology of the Niemytzki plane
[is finer than the Euclidean one](results/finer-than-euclidean.md). Every nonempty open set $U$ of
the Niemytzki plane contains a nonempty Euclidean open set: $U$ contains a point $q \in H$ (if
$(x, 0) \in U$, then $U$ contains a disc $D_r(x)$), and then a Euclidean open disc centred at $q$
and contained in $H$. So the Niemytzki plane is a Baire space, by the theorem that
[a finer topology whose nonempty open sets contain nonempty open sets of a Baire topology is Baire](../../theorems/baire-finer-topology.md).
$\blacksquare$
