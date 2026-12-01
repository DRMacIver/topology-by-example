---
name: A disjoint sum is locally arc connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_sum_iff
---
## Statement

A disjoint sum is [locally arc connected](../properties/locally-arc-connected.md)
if and only if both summands are locally arc connected.

## Proof

Each summand is homeomorphic to an open subspace of the sum. A basis of arc
connected open neighbourhoods therefore restricts to such a basis in each
summand. Conversely, an arc connected open neighbourhood in a summand is
also arc connected and open in the sum. Bases in the two summands together
give a basis in the sum. $\blacksquare$
