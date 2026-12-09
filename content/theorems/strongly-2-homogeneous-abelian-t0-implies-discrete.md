---
name: Strongly 2-homogeneous T0 spaces with an abelian homeomorphism group are discrete
kind: implication
hypotheses:
- strongly-2-homogeneous
- abelian-homeomorphism-group
- t0
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete
---
## Statement

Every [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) [$T_0$](../properties/t0.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [discrete](../properties/discrete.md).

## Proof

If $X$ had three distinct points $a, b, c$, strong 2-homogeneity would yield an autohomeomorphism fixing $a$ and sending $b$ to $c$, contradicting unique homogeneity (which follows from homogeneity and abelianness). Thus $|X| \le 2$, and a finite $T_0$ homogeneous space is discrete. $\blacksquare$
