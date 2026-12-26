---
name: "The local Lindelöf property in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [locally Lindelöf](../properties/locally-lindelof.md)
if and only if $X$ and $Y$ are both [locally Lindelöf](../properties/locally-lindelof.md).

## Proof

Each summand is an open and closed [subspace](closed-subspace-locally-lindelof.md), so the property
passes to the summands. Conversely, take at any point a Lindelöf neighbourhood
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
