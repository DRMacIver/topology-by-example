---
name: Rigid spaces failing the homeomorphism fixed-point property do not admit a topological
  group structure
kind: implication
hypotheses:
- rigid
- ~homeomorphism-fixed-point-property
conclusion: ~admits-topological-group-structure
status: lean
lean: TopologyByExample.HomeoGroups.rigid_not_hfpp_not_admitsGroup
---
## Statement

No [rigid](../properties/rigid.md) space without the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

A rigid space failing the homeomorphism fixed-point property must be empty, whereas a topological group contains an identity element and is therefore nonempty. $\blacksquare$
