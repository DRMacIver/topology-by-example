---
name: Scattered spaces without isolated points have no dispersion point
kind: implication
hypotheses:
- scattered
- ~has-isolated-point
conclusion: ~has-dispersion-point
status: lean
lean: TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint
---
## Statement

No [scattered](../properties/scattered.md) space without an [isolated point](../properties/has-isolated-point.md) [has a dispersion point](../properties/has-dispersion-point.md).

## Proof

A scattered space with no isolated points is empty and therefore cannot contain a dispersion point. $\blacksquare$
