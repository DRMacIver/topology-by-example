---
name: Finitely many open sets give finitely many homeomorphism orbits
kind: implication
hypotheses: [finitely-many-open-sets]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.FiniteOpens.orbits
---
## Statement

A space with [finitely many open sets](../properties/finitely-many-open-sets.md)
has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Group points according to the open sets containing them. There are only
finitely many classes. A transposition within a class leaves every open set
invariant, so each class lies in one orbit. $\blacksquare$
