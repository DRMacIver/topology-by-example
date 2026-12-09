---
name: Strongly locally homogeneous T0 spaces with an abelian homeomorphism group are
  discrete
kind: implication
hypotheses:
- strongly-locally-homogeneous
- abelian-homeomorphism-group
- t0
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.slh_abelian_t0_discrete
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) [$T_0$](../properties/t0.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [discrete](../properties/discrete.md).

## Proof

For any point $x$, if $x$ were not isolated then $T_0$ separation and strong local homogeneity would give a small open neighbourhood $U \ni x$ missing some point $y$ and a non-identity autohomeomorphism supported in $U$ moving $x$ to another point $z \in U$; repeating inside $U \setminus \{x\}$ or conjugating inside the orbit contradicts commutativity, forcing every point to be isolated. $\blacksquare$
