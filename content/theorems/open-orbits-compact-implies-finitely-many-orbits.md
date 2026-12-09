---
name: Compact spaces with open homeomorphism orbits have finitely many orbits
kind: implication
hypotheses:
- open-orbits
- compact
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.HomeoGroups.openOrbits_compact_finitelyManyOrbits
---
## Statement

Every [compact](../properties/compact.md) space with [open homeomorphism orbits](../properties/open-orbits.md) has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

The orbits form a pairwise disjoint open cover of the compact space, so finitely many of them cover the entire space. $\blacksquare$
