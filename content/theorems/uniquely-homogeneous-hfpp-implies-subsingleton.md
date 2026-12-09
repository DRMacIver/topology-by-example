---
name: Uniquely homogeneous spaces with the homeomorphism fixed-point property have
  at most one point
kind: implication
hypotheses:
- uniquely-homogeneous
- homeomorphism-fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.uniquelyHomogeneous_hfpp_subsingleton
---
## Statement

Every [uniquely homogeneous](../properties/uniquely-homogeneous.md) space with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [has at most one point](../properties/subsingleton.md).

## Proof

If $a \ne b$, the unique autohomeomorphism $h$ with $h(a) = b$ has a fixed point $z$, which forces $h = \operatorname{id}$ by unique homogeneity at $z$, contradicting $h(a) = b \ne a$. $\blacksquare$
