---
name: Compact subsets of submaximal spaces with finite cellularity
kind: implication
hypotheses: [submaximal, countably-many-regular-open-sets]
conclusion: anticompact
status: lean
lean: TopologyByExample.SubmaximalSpace.anticompact_of_regularOpens
---
## Statement

Every [submaximal](../properties/submaximal.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [anticompact](../properties/anticompact.md).

## Proof

The isolated singletons form a disjoint family of nonempty open
sets, so there are [only finitely many](finite-regular-open-algebra.md).
Each compact set also contains
[only finitely many nonisolated points](submaximal-compact-nonisolated.md). $\blacksquare$
