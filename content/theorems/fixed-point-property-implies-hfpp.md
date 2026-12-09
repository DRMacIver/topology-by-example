---
name: The fixed-point property implies the homeomorphism fixed-point property
kind: implication
hypotheses:
- fixed-point-property
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.fixedPointProperty_hfpp
---
## Statement

Every space with the [fixed-point property](../properties/fixed-point-property.md) has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Every autohomeomorphism is a continuous self-map and therefore has a fixed point. $\blacksquare$
