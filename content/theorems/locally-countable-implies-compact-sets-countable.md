---
name: Compact subsets of locally countable spaces are countable
kind: implication
hypotheses: [locally-countable]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.of_locallyCountable
---
## Statement

Every [locally countable](../properties/locally-countable.md) space has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

The countable open neighbourhoods cover the space. Finitely many
cover any given compact set, so that set is countable. $\blacksquare$
