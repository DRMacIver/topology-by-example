---
name: 'A finite topology gives a locally finite base'
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: locally-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.of_finiteOpens
---
## Statement

A space with [finitely many open sets](../properties/finitely-many-open-sets.md)
has a [locally finite base](../properties/locally-finite-base.md).

## Proof

Take all open sets as the base. The whole space meets only finitely
many of them. $\blacksquare$
