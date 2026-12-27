---
name: "Local countable $k$-networks in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
if and only if $X$ and $Y$ both [locally have a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Each summand is an open and closed [subspace](subspace-locally-countable-k-network.md), so the property
passes to the summands. Conversely, take at any point a neighbourhood with a countable $k$-network
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
