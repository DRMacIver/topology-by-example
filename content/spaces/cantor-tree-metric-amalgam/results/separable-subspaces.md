---
name: Every separable subspace is totally disconnected
status: lean
lean: TopologyByExample.MetricZFC.isTotallyDisconnected_of_isSeparable
order: 1
---
## Statement

Every [separable](../../../properties/separable.md) subspace of $X$ is
[totally disconnected](../../../properties/totally-disconnected.md).

## Proof

The maps of the pieces to the
[planar set](../../cantor-tree-biconnected-set/index.md) $M$ agree on the
common copy $E$ of $D$. Give $M$ the planar distance truncated at one.
The piece metrics dominate distances between images, so the induced map
$f:X\to M$ is nonexpanding. Over each $d\in D$ its fibre
is the single point labelled $d$. Any other fibre is a union of subspaces
of the totally disconnected pieces off $E$. These parts of the pieces are
disjoint and open, so any connected subset of the fibre lies in one piece
and has at most one point.

The metrizable biconnected space $M$ is
[punctiform](../../../theorems/biconnected-t2-implies-punctiform.md).
The image of $E$ is countable, and each open part of a piece off $E$
maps into the compact Cantor set used to parametrise that piece.
A separable subspace $A$ of $X$ is
[second countable](../../../theorems/separable-metrizable-implies-second-countable.md).
Thus $A\setminus E$ is second countable and hence Lindelöf.
The [light map criterion](../../../theorems/light-map-lindelof-complement.md)
applied to $f$ gives the conclusion. $\blacksquare$
