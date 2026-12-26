---
name: "Local countable networks in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-countable-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ [locally has a countable network](../properties/locally-countable-network.md)
if and only if $X$ and $Y$ both [locally have a countable network](../properties/locally-countable-network.md).

## Proof

Each summand is an open and closed [subspace](subspace-locally-countable-network.md), so the property
passes to the summands. Conversely, take at any point a neighbourhood with a countable network
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
