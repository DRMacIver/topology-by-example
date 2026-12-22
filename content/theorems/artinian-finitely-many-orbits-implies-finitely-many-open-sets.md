---
name: An Artinian space with finitely many homeomorphism orbits has finitely many open sets
kind: implication
hypotheses: [artinian, finitely-many-orbits]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ArtinianSpace.finite_opens_of_finite_orbits
---
## Statement

An [Artinian space](../properties/artinian.md) with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Each orbit meets
[only finitely many classes of topologically indistinguishable points](artinian-orbit-indistinguishability-classes.md).
There are finitely many orbits, so there are finitely many such classes
altogether. Every open set is a union of these classes. $\blacksquare$
