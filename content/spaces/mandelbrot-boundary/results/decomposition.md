---
name: 'Decomposition of boundary continua'
status: lean
lean: TopologyByExample.MandelbrotBoundary.hereditarilyDecomposableSpace
order: 21
---
## Statement

Every compact connected subset of $B$ containing at least two points
is the union of two proper compact connected subsets.

## Proof

Every such subset is [locally connected](hereditary.md).
Apply the [decomposition criterion](../../../theorems/locally-connected-subcontinua-decompose.md)
in the Hausdorff boundary. $\blacksquare$
