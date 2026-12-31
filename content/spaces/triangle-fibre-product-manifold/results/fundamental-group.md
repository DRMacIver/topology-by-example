---
name: The infinite perfect fundamental group
order: 2
status: lean
lean: TopologyByExample.TriangleGroups.PairedPlanes.deckGroup
---
## Statement

At every base point the fundamental group of $M$ is isomorphic
to $\Gamma$, which is infinite and perfect.

## Proof

Lifting loops to the [universal cover](covering.md) identifies the
fundamental group with the covering group, using inversion if the
composition conventions give the opposite group. The
[fibre product is perfect](../../../theorems/triangle-fibre-product-perfect.md).

To see infinitude, each plane is covered by translates of its compact
[closed triangle](../../../theorems/triangle-group-reduction.md), so
each reflection group is infinite. The subgroup $D\times D'$ has
index four in $W\times W'$. Inside $D\times D'$ the subgroup $\Gamma$
is the preimage of the diagonal in $A_{17}\times A_{17}$, hence also
has finite index. Thus $\Gamma$ is infinite. $\blacksquare$
