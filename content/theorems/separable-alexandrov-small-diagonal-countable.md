---
name: Separable Alexandrov spaces with small diagonal
kind: implication
hypotheses: [alexandrov, separable, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_separable
---
## Statement

Every [separable](../properties/separable.md) [Alexandrov](../properties/alexandrov.md) space with a [small diagonal](../properties/small-diagonal.md)
is [countable](../properties/countable.md).

## Proof

The union of a countable dense set with a
[countable set containing all nonisolated points](small-diagonal-alexandrov.md)
covers the space, since a dense set contains every isolated point. $\blacksquare$
