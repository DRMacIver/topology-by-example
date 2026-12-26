---
name: σ-discreteness of Alexandrov spaces with small diagonal
kind: implication
hypotheses: [alexandrov, small-diagonal]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SmallDiagonal.sigmaDiscrete
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space with a [small diagonal](../properties/small-diagonal.md) is [σ-discrete](../properties/sigma-discrete.md).

## Proof

Take a [countable open set containing the nonisolated points](small-diagonal-alexandrov.md).
Cover the countable open set by its singletons. Its complement
is a single discrete subspace. $\blacksquare$
