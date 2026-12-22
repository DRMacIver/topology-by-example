---
name: 'Infinite Toronto spaces have no cut points'
kind: implication
hypotheses: [~finite, toronto]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.noCutPoint_of_infinite_toronto
---
## Statement

No [infinite](../properties/finite.md) [Toronto space](../properties/toronto.md)
has a [cut point](../properties/has-cut-point.md).

## Proof

Removing one point leaves a subspace of the same cardinality. This
subspace is therefore homeomorphic to the original space, so if the
original space is connected, every puncture is connected too. $\blacksquare$
