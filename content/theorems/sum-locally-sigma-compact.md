---
name: "Local σ-compactness in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-sigma-compact
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [locally σ-compact](../properties/locally-sigma-compact.md)
if and only if $X$ and $Y$ are both [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Each summand is an open and closed [subspace](closed-subspace-locally-sigma-compact.md), so the property
passes to the summands. Conversely, take at any point a σ-compact neighbourhood
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
