---
value: true
status: lean
lean: TopologyByExample.HalfDisc.baireSpace
---
The closed half-plane with its Euclidean topology is a closed subset of the complete metric space
$\mathbb{R}^2$, so it is [a Baire space](../../theorems/completely-metrizable-implies-baire.md). The
identity map onto it is continuous, since [the topology is finer](results/finer-than-euclidean.md),
and every nonempty open set $U$ contains a nonempty Euclidean open set: $U$ contains a point of $H$
(if $(x, 0) \in U$, then $U$ contains some $H_r(x)$), and then a small Euclidean disc about it. So
the space is a Baire space by the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md).
$\blacksquare$
