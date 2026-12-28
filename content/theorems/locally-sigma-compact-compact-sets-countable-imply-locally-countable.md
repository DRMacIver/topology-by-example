---
name: Local countability from σ-compact neighbourhoods
kind: implication
hypotheses: [locally-sigma-compact, compact-sets-countable]
conclusion: locally-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.locallyCountable
---
## Statement

A [locally σ-compact](../properties/locally-sigma-compact.md) space with
[only countable compact subsets](../properties/compact-sets-countable.md)
is [locally countable](../properties/locally-countable.md).

## Proof

A σ-compact neighbourhood is the union of countably many compact sets,
each of which is countable by hypothesis. $\blacksquare$
