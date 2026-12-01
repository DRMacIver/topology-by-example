---
name: Closed disjoint sums of plank quadrants
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_bandMap
order: 50
---
## Statement

For an integer $n$, the union $B_n$ of the $n$-th quadrants in all
copies is a closed subspace homeomorphic to their topological disjoint sum.

## Proof

The map from the disjoint sum to $X$ is continuous on every summand
and is injective. Take a closed set in the sum. Its image has, in each
copy $T_i$, the specified closed subset of the $n$-th quadrant as its
ordinary preimage. This subset is closed in $T_i$, by the
[closed quadrant embedding](../../tychonoff-corkscrew/results/closed-plank.md).
The full preimage adds at most the two ends. It is therefore closed in
every copy, so the map from the disjoint sum is closed. $\blacksquare$
