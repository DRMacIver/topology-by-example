---
name: "The local countable chain condition in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: locally-ccc
status: lean
lean: TopologyByExample.LocallyCCCSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ satisfies [the local countable chain condition](../properties/locally-ccc.md)
if and only if $X$ and $Y$ both satisfy [the local countable chain condition](../properties/locally-ccc.md).

## Proof

Each summand is an open and closed [subspace](open-subspace-locally-ccc.md), so the property
passes to the summands. Conversely, take at any point a neighbourhood satisfying the countable chain condition
in its own summand. Since the summand is open, this is a neighbourhood
in the sum, with the same subspace topology. $\blacksquare$
