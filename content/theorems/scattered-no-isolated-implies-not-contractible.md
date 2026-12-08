---
name: Scattered spaces without isolated points are not contractible
kind: implication
hypotheses:
- scattered
- ~has-isolated-point
conclusion: ~contractible
status: lean
lean: TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible
---
## Statement

No [scattered](../properties/scattered.md) space without an [isolated point](../properties/has-isolated-point.md) is [contractible](../properties/contractible.md).

## Proof

A scattered space with no isolated points is empty, whereas every contractible space is nonempty. $\blacksquare$
