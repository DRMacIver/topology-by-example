---
name: Strongly 2-homogeneous uniquely homogeneous T0 spaces are discrete
kind: implication
hypotheses:
- strongly-2-homogeneous
- uniquely-homogeneous
- t0
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_uniquelyHomogeneous_t0_discrete
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), [uniquely homogeneous](../properties/uniquely-homogeneous.md) [$T_0$](../properties/t0.md) space is [discrete](../properties/discrete.md).

## Proof

With three distinct points $a, b, c$, strong 2-homogeneity produces a non-identity autohomeomorphism fixing $a$, contradicting unique homogeneity. Thus $|X| \le 2$, and every finite $T_0$ homogeneous space is discrete. $\blacksquare$
