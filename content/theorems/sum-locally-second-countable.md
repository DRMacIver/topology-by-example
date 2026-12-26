---
name: "Local second countability in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [locally second countable](../properties/locally-second-countable.md)
if and only if $X$ and $Y$ are both [locally second countable](../properties/locally-second-countable.md).

## Proof

Each summand is an open and closed [subspace](subspace-locally-second-countable.md), so the property
passes to the summands. Conversely, take at any point a second countable neighbourhood
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
