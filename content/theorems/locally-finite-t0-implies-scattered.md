---
name: 'Locally finite $T_0$ spaces are scattered'
kind: implication
hypotheses: [locally-finite, t0]
conclusion: scattered
status: lean
lean: TopologyByExample.LocallyFiniteSpace.scattered
cross_ids:
  pi-base: [T000307]
---
## Statement

Every [locally finite](../properties/locally-finite.md) [$T_0$](../properties/t0.md) space is [scattered](../properties/scattered.md).

## Proof

For a nonempty subset $A$ take a finite open set $U$ meeting $A$ of
smallest possible size. If $U$ contained two distinct points of $A$,
an open set distinguishing them would cut $U$ down to a smaller open
set still meeting $A$. Thus $U$ isolates a point of $A$. $\blacksquare$
