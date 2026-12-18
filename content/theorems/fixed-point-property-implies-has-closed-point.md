---
name: Spaces with the fixed-point property have a closed point
kind: implication
hypotheses: [fixed-point-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.FixedPointProperty.hasClosedPoint
---
## Statement

Every space with the
[fixed-point property](../properties/fixed-point-property.md)
[has a closed point](../properties/has-closed-point.md).

## Proof

The identity map has a fixed point, so the space is nonempty.
The closure of any one point
[contains a closed point](fixed-point-property-closed-specialization.md).
$\blacksquare$
