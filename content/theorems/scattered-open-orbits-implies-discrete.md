---
name: Scattered spaces with open homeomorphism orbits are discrete
kind: implication
hypotheses: [scattered, open-orbits]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_scattered_openOrbits
---
## Statement

Every [scattered](../properties/scattered.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [discrete](../properties/discrete.md).

## Proof

Each orbit has a point isolated in that orbit. Since the orbit is open,
the point is isolated in the whole space. Homeomorphisms preserve isolated
points, so every point of the orbit is isolated. $\blacksquare$
