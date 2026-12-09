---
name: Strongly locally homogeneous spaces have open homeomorphism orbits
kind: implication
hypotheses:
- strongly-locally-homogeneous
conclusion: open-orbits
status: lean
lean: TopologyByExample.HomeoGroups.slh_openOrbits
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Each point $y$ in an orbit has an open neighbourhood $U$ inside which every point can be carried to $y$ by an autohomeomorphism, so $U$ is contained in the orbit of $y$. $\blacksquare$
