---
name: Discrete spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses:
- discrete
- torsion-homeomorphism-group
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.discrete_torsionHomeo_finite
---
## Statement

Every [discrete](../properties/discrete.md) space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

An infinite discrete space contains a copy of $\mathbb{Z}$, on which shifting by $+1$ and fixing the complement yields an autohomeomorphism of infinite order. $\blacksquare$
