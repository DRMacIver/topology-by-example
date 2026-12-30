---
name: Čech-complete Δ-spaces are scattered
kind: implication
hypotheses: [cech-complete, delta-set-space]
conclusion: scattered
status: lean
lean: TopologyByExample.CechCompleteSpace.scattered_of_deltaSetSpace
references:
  - {source: kakol-leiderman-2021-distinguished, locator: "Theorem 3.4 (arXiv version)", note: "this theorem"}
---
## Statement

Every [Čech-complete](../properties/cech-complete.md)
[Δ-space](../properties/delta-set-space.md) is
[scattered](../properties/scattered.md).

## Proof

Every compact subspace [inherits the Δ property](delta-set-space-continuous-injections.md).
It is compact Hausdorff and hence countably compact and Urysohn, so
[it is scattered](countably-compact-urysohn-delta-set-space-imply-scattered.md).
Now apply the [compact subspace criterion](cech-complete-scattered-compact-subspaces.md).
$\blacksquare$
