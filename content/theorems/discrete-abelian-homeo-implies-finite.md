---
name: Discrete spaces with an abelian homeomorphism group are finite
kind: implication
hypotheses:
- discrete
- abelian-homeomorphism-group
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.discrete_abelianHomeo_finite
---
## Statement

Every [discrete](../properties/discrete.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

If a discrete space has three distinct points $a, b, c$, then the transpositions $(a\ b)$ and $(b\ c)$ are autohomeomorphisms that fail to commute, so a discrete space with an abelian homeomorphism group has at most two points and is finite. $\blacksquare$
