---
name: Scattered spaces without isolated points lack the fixed-point property
kind: implication
hypotheses:
- scattered
- ~has-isolated-point
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.scattered_no_isolated_not_fixedPointProperty
---
## Statement

No [scattered](../properties/scattered.md) space without an [isolated point](../properties/has-isolated-point.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A scattered space with no isolated points is empty, so the identity map has no fixed point. $\blacksquare$
