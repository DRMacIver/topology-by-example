---
name: Local countability of Alexandrov spaces with small diagonal
kind: implication
hypotheses: [alexandrov, small-diagonal]
conclusion: locally-countable
status: lean
lean: TopologyByExample.SmallDiagonal.locallyCountable
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space with a [small diagonal](../properties/small-diagonal.md) is [locally countable](../properties/locally-countable.md).

## Proof

Take a [countable open set containing the nonisolated points](small-diagonal-alexandrov.md).
The countable open set gives the required neighbourhood at each
of its points. At the remaining points use singletons. $\blacksquare$
