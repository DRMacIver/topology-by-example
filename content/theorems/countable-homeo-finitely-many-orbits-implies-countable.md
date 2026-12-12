---
name: Spaces with countable homeomorphism group and finitely many orbits are countable
kind: implication
hypotheses: [countable-homeomorphism-group, finitely-many-orbits]
conclusion: countable
status: lean
lean: TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable
---
## Statement

Every space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) and [finitely many orbits](../properties/finitely-many-orbits.md) is [countable](../properties/countable.md).

## Proof

Each orbit is the image of the countable group under evaluation at one of its points. The space is a finite union of these countable sets. $\blacksquare$
