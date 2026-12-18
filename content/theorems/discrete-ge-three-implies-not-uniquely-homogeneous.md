---
name: Discrete spaces of at least three points are not uniquely homogeneous
kind: implication
hypotheses: [discrete, at-least-three-points]
conclusion: ~uniquely-homogeneous
status: lean
lean: TopologyByExample.SmallPropertySets.not_uniquelyHomogeneous_of_discrete_ge_three
---
## Statement

No [discrete](../properties/discrete.md) space with [at least three points](../properties/at-least-three-points.md) is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Choose three distinct points $a, b, c$. Both the identity and the transposition $(b\;c)$ are autohomeomorphisms fixing $a$, so the point-stabiliser of $a$ is nontrivial. $\blacksquare$
