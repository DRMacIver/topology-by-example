---
name: Connected first-countable Hausdorff spaces with compact neighbourhoods have size at most the continuum
kind: implication
hypotheses: [connected, first-countable, weakly-locally-compact, t2]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ChartDiagonal.connected_card
---
## Statement

Every [connected](../properties/connected.md),
[first-countable](../properties/first-countable.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
[Hausdorff](../properties/t2.md) space has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

The empty space satisfies the bound. Otherwise each compact
neighbourhood is first countable and Hausdorff as a subspace, so
[it has size at most the continuum](compact-first-countable-t1-implies-cardinality-at-most-c.md).
Any point therefore has a
[clopen neighbourhood of size at most the continuum](first-countable-small-clopen-neighbourhoods.md).
By connectedness that neighbourhood is the whole space. $\blacksquare$
