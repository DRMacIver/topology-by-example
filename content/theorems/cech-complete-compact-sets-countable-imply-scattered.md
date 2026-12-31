---
name: Čech-complete spaces with countable compact subsets are scattered
kind: implication
hypotheses: [cech-complete, compact-sets-countable]
conclusion: scattered
status: lean
lean: TopologyByExample.CechCompleteSpace.scattered_of_compactSetsCountable
---
## Statement

A [Čech-complete](../properties/cech-complete.md) space in which
[every compact subset is countable](../properties/compact-sets-countable.md)
is [scattered](../properties/scattered.md).

## Proof

Each compact subspace is countable and Hausdorff, hence
[scattered](compact-t2-countable-implies-scattered.md). These subspaces
[detect scatteredness](cech-complete-scattered-compact-subspaces.md)
of the whole space. $\blacksquare$
