---
name: Spaces with finitely many open sets are Alexandrov
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: alexandrov
status: lean
lean: TopologyByExample.FiniteOpens.alexandrovDiscrete
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

An arbitrary intersection of open sets is an intersection of finitely many distinct open sets, hence is open. $\blacksquare$
