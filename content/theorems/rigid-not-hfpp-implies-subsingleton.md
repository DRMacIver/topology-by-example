---
name: Rigid spaces failing the homeomorphism fixed-point property have at most one
  point
kind: implication
hypotheses:
- rigid
- ~homeomorphism-fixed-point-property
conclusion: subsingleton
status: lean
lean: TopologyByExample.HomeoGroups.rigid_not_hfpp_subsingleton
---
## Statement

Every [rigid](../properties/rigid.md) space without the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [has at most one point](../properties/subsingleton.md).

## Proof

If a rigid space is nonempty, then its only autohomeomorphism is the identity, which fixes every point. Hence a rigid space without the homeomorphism fixed-point property must be empty, and in particular has at most one point. $\blacksquare$
