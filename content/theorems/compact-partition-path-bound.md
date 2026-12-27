---
name: The cardinality of a nonconstant path in a T₁ space
kind: general
concerns: {properties: [t1, totally-path-disconnected, path-connected]}
status: lean
lean: TopologyByExample.SmallSpaces.compactPartitionNumber_le_path
---
## Statement

Every nonconstant path in a [T₁ space](../properties/t1.md) takes at
least as many distinct values as the
[compact partition number](compact-partition-number.md).

## Proof

A path with countable image is constant since
[countable T₁ spaces are totally path disconnected](countable-t1-implies-totally-path-disconnected.md).
The nonempty fibres of a nonconstant path thus form an uncountable
partition of $[0,1]$. Each fibre is closed by the T₁ assumption
and hence compact. Apply the
[bound for Polish spaces](compact-partitions-polish-bound.md).
$\blacksquare$
