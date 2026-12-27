---
property: realcompact
value: true
when: [finitary, bounded]
status: lean
lean: TopologyByExample.PointwisePerm.Data.finitary_small
lean_proof: 'TopologyByExample.PointwisePerm.Data.finitary_small d h_finitary h_bounded'
---
Since $|I|\le\mathfrak c$, the set $I$ has
[cardinality below every measurable cardinal](../../../theorems/cardinality-at-most-2-to-c-implies-below-measurable.md).
Apply the [realcompactness criterion](../results/realcompactness.md)
for the finitary group. $\blacksquare$
