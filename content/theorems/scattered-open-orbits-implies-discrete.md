---
name: Scattered spaces with open homeomorphism orbits are discrete
kind: implication
hypotheses: [scattered, open-orbits]
conclusion: discrete
status: lean
lean: TopologyByExample.HarvestedImplications.discrete_of_scattered_openOrbits
---
## Statement

Every [scattered](../properties/scattered.md) space with
[open homeomorphism orbits](../properties/open-orbits.md) is
[discrete](../properties/discrete.md).

## Proof

The orbit of a point $x$ has an isolated point $y$ by scatteredness.
Since the orbit is open, $y$ is isolated in the whole space.
A homeomorphism carrying $y$ to $x$ shows that $x$ too is isolated.
$\blacksquare$
