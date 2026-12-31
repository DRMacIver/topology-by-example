---
name: Projectively Rothberger Čech-complete spaces are scattered
kind: implication
hypotheses: [cech-complete, projectively-rothberger]
conclusion: scattered
status: lean
lean: TopologyByExample.CechCompleteSpace.scattered_of_projectivelyRothberger
---
## Statement

Every [projectively Rothberger](../properties/projectively-rothberger.md)
[Čech-complete](../properties/cech-complete.md) space is
[scattered](../properties/scattered.md).

## Proof

The space is Tychonoff, hence functionally Hausdorff. Every compact
subspace is pseudocompact, so [it is scattered](projectively-rothberger-pseudocompact-injections.md).
This [implies scatteredness](cech-complete-scattered-compact-subspaces.md)
of the whole space. $\blacksquare$
