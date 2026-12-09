---
name: Strongly locally homogeneous uniquely homogeneous T0 spaces are discrete
kind: implication
hypotheses:
- strongly-locally-homogeneous
- uniquely-homogeneous
- t0
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.slh_uniquelyHomogeneous_t0_discrete
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), [uniquely homogeneous](../properties/uniquely-homogeneous.md) [$T_0$](../properties/t0.md) space is [discrete](../properties/discrete.md).

## Proof

If a point $x$ had a proper open neighbourhood $U$ containing a second point $z \ne x$, strong local homogeneity would yield a non-identity autohomeomorphism fixing every point outside $U$, contradicting unique homogeneity. Hence every point in a $T_0$ space is isolated. $\blacksquare$
