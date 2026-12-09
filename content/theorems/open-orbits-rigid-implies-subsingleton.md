---
name: Rigid spaces with open homeomorphism orbits have at most one point
kind: implication
hypotheses:
- open-orbits
- rigid
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.openOrbits_rigid_subsingleton
---
## Statement

Every [rigid](../properties/rigid.md) space with [open homeomorphism orbits](../properties/open-orbits.md) [has at most one point](../properties/subsingleton.md).

## Proof

In a rigid space each orbit is a singleton, so open orbits make the space discrete; any two distinct points could then be swapped by a transposition homeomorphism, contradicting rigidity. $\blacksquare$
