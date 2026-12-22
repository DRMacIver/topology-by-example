---
name: Door spaces have at most three homeomorphism orbits
kind: implication
hypotheses: [door]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.DoorSpace.finite_orbits
---
## Statement

Every [door space](../properties/door.md) has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
in fact at most three.

## Proof

A singleton is open only, closed only, or clopen. Two points of
the same type [can be transposed](door-transpositions.md), so each
type contributes at most one orbit. $\blacksquare$
