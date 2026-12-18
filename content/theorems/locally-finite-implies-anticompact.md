---
name: 'Locally finite spaces are anticompact'
kind: implication
hypotheses: [locally-finite]
conclusion: anticompact
status: lean
lean: TopologyByExample.LocallyFiniteSpace.anticompact
cross_ids:
  pi-base: [T000293]
---
## Statement

Every [locally finite](../properties/locally-finite.md) space is [anticompact](../properties/anticompact.md).

## Proof

Cover a compact set by finite open neighbourhoods of its points. Finitely many suffice, so the set is finite. $\blacksquare$
