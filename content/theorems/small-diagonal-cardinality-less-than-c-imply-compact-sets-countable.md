---
name: Compact subsets of spaces smaller than the continuum with a small diagonal
kind: implication
hypotheses: [small-diagonal, cardinality-less-than-c]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SmallDiagonal.compactSetsCountable_of_small
---
## Statement

A space of [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md)
with a [small diagonal](../properties/small-diagonal.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Each compact subset [inherits the small diagonal](small-diagonal-injections.md).
If uncountable it would have
[at least $\mathfrak c$ points](compact-small-diagonal-cardinality.md).
$\blacksquare$
