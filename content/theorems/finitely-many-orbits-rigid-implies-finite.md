---
name: Rigid spaces with finitely many homeomorphism orbits are finite
kind: implication
hypotheses:
- finitely-many-orbits
- rigid
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finitelyManyOrbits_rigid_finite
---
## Statement

Every [rigid](../properties/rigid.md) space with [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) is [finite](../properties/finite.md).

## Proof

Rigidity forces every orbit to be a singleton, so the underlying set is in bijection with the finite set of orbits. $\blacksquare$
