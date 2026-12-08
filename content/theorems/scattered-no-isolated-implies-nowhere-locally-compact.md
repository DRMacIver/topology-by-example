---
name: Scattered spaces without isolated points are nowhere locally compact
kind: implication
hypotheses:
- scattered
- ~has-isolated-point
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact
---
## Statement

Every [scattered](../properties/scattered.md) space without an [isolated point](../properties/has-isolated-point.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

A scattered space with no isolated points is empty, so every compact subset is empty and has empty interior. $\blacksquare$
