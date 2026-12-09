---
name: Finite T0 homogeneous spaces are discrete
kind: implication
hypotheses:
- finite
- t0
- homogeneous
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.finite_t0_homogeneous_discrete
---
## Statement

Every [finite](../properties/finite.md) [$T_0$](../properties/t0.md) [homogeneous](../properties/homogeneous.md) space is [discrete](../properties/discrete.md).

## Proof

In a finite $T_0$ space, the specialisation preorder is a finite partial order and therefore has a maximal element, whose singleton is open. Homogeneity transfers this open singleton to every point of the space. $\blacksquare$
