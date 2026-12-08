---
name: Second countable scattered spaces are σ-compact
kind: implication
hypotheses:
- second-countable
- scattered
conclusion: sigma-compact
status: lean
lean: TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact
---
## Statement

Every [second countable](../properties/second-countable.md) [scattered](../properties/scattered.md) space is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

A second countable scattered space is countable, hence a countable union of compact singletons. $\blacksquare$
