---
name: Small diagonals without isolated points
kind: implication
hypotheses: [alexandrov, small-diagonal, ~has-isolated-point]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_no_isolated
---
## Statement

An [Alexandrov](../properties/alexandrov.md) space with a [small diagonal](../properties/small-diagonal.md) and no
[isolated point](../properties/has-isolated-point.md) is [countable](../properties/countable.md).

## Proof

The [countable set containing all nonisolated points](small-diagonal-alexandrov.md)
must be the entire space. $\blacksquare$
