---
name: "Local separability in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-separable
status: lean
lean: TopologyByExample.LocallySeparableSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [locally separable](../properties/locally-separable.md)
if and only if $X$ and $Y$ are both [locally separable](../properties/locally-separable.md).

## Proof

Each summand is an open and closed [subspace](open-subspace-locally-separable.md), so the property
passes to the summands. Conversely, take at any point a separable neighbourhood
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
