---
name: The cardinal threshold for paths in cofinite spaces
kind: general
concerns: {properties: [has-cofinite-topology, totally-path-disconnected]}
status: lean
lean: TopologyByExample.HasCofiniteTopology.totallyPathDisconnected_iff_lt_compactPartitionNumber
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [totally path disconnected](../properties/totally-path-disconnected.md)
if and only if its cardinality is less than the
[compact partition number](compact-partition-number.md).

## Proof

Below the threshold every path is constant by the
[bound for T₁ spaces](compact-partition-path-bound.md).
At or above the threshold the space is
[contractible](dense-cofinite-subspace-contraction.md), taking the
whole space as the dense subspace. It is uncountable, so paths
between distinct points exist. $\blacksquare$
