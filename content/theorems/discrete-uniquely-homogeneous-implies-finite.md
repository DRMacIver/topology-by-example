---
name: Uniquely homogeneous discrete spaces are finite
kind: implication
hypotheses:
- discrete
- uniquely-homogeneous
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite
---
## Statement

Every [discrete](../properties/discrete.md) [uniquely homogeneous](../properties/uniquely-homogeneous.md) space is [finite](../properties/finite.md).

## Proof

If a discrete space has three distinct points $a, b, c$, then both the identity and the transposition $(b\ c)$ fix $a$, violating unique homogeneity; hence the space has at most two points. $\blacksquare$
