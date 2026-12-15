---
name: Spaces with finitely many open sets are Baire
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: baire
status: lean
lean: TopologyByExample.FiniteOpens.baireSpace
---
## Statement

Every space with [finitely many open sets](../properties/finitely-many-open-sets.md) is a [Baire space](../properties/baire.md).

## Proof

A countable intersection of dense open sets is an intersection of finitely many distinct dense open sets, hence is a finite intersection of dense open sets, which is dense. $\blacksquare$
