---
name: Countability from a compact cover
kind: implication
hypotheses: [sigma-compact, compact-sets-countable]
conclusion: countable
status: lean
lean: TopologyByExample.CompactSetsCountable.countable_of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space with [only countable compact subsets](../properties/compact-sets-countable.md) is [countable](../properties/countable.md).

## Proof

A countable cover by compact sets expresses the space as
a countable union of countable sets. $\blacksquare$
