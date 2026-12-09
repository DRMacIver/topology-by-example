---
name: Spaces with finite homeomorphism group and finitely many orbits are finite
kind: implication
hypotheses:
- finite-homeomorphism-group
- finitely-many-orbits
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finiteHomeo_finitelyManyOrbits_finite
---
## Statement

Every space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) and [finitely many orbits](../properties/finitely-many-orbits.md) is [finite](../properties/finite.md).

## Proof

Every orbit under a finite homeomorphism group is finite, and a finite union of finite orbits is finite. $\blacksquare$
