---
name: The union of the two layers is not a shore set
status: lean
lean: TopologyByExample.FoldedFan.union_not_shore
---
## Statement

The set $L_1\cup L_3$ is not a
[shore set](../../../theorems/shore-set-open-test.md).

## Proof

The regions below height $1/2$ and above height $7/2$ are saturated,
so their images are nonempty open sets. Let $K$ be a subcontinuum
meeting both. Take a spoke through a high point of $K$. If $K$
contains the vertex, it contains a low point on this spoke. Otherwise
it stays on this spoke since distinct addresses can be separated off
the vertex.

One marked height $i$ on this spoke lies outside the entire fold.
The images of $[0,i]$ and $[i,4]$ are closed and meet only at
height $i$. The [intersection of $K$ with this spoke](cut.md) is
connected and meets both sides, so it meets $L_i$. $\blacksquare$
