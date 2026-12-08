---
name: Scattered spaces without isolated points admit no topological group structure
kind: implication
hypotheses:
- scattered
- ~has-isolated-point
conclusion: ~admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure
---
## Statement

No [scattered](../properties/scattered.md) space without an [isolated point](../properties/has-isolated-point.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

A scattered space with no isolated points is empty, whereas every group has an identity element. $\blacksquare$
