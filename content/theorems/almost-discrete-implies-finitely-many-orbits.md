---
name: Almost discrete spaces have finitely many homeomorphism orbits
kind: implication
hypotheses: [almost-discrete]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.finite_orbits_of_almostDiscrete
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space has
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Apply the [finite exceptional set argument](finite-nonisolated-implies-finitely-many-orbits.md)
with the unique nonisolated point $p$ as the only exception. The isolated
points fall into at most two orbits, according as they do or do not
belong to every neighbourhood of $p$. $\blacksquare$
