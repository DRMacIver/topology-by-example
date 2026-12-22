---
name: Covering dimension exactly two
status: lean
order: 1
lean: TopologyByExample.MarkerCut.MarkerDoubleCut.dimension
---
## Statement

The doubled marked dispersion tree over $R_2$ has covering dimension two.

## Proof

The [closed copy at the root](../dim-at-most-one.md) gives the lower
bound. The root has [dimension two](../../rsw-two-coordinate-section/results/dimension.md),
so the [dimension bound for marked railway trees](../../../theorems/marked-railway-dimension.md)
gives $\dim W\le2$. The puncture consists of two clopen copies
of $W$, so the [closed sum theorem](../../../theorems/covering-dimension-countable-closed-sum.md)
applies. The bound [extends across the point at infinity](../../../theorems/covering-dimension-puncture.md).
$\blacksquare$
