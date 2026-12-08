---
name: Closed-point wedges of crowded spaces have no isolated points
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, arg1.has-isolated-point, arg2.has-isolated-point, ~result.has-isolated-point]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_hasIsolatedPoint
lean_proof: "fun hX hY h ↦ by let := hX; let := hY; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun h1 ↦ Classical.byContradiction fun h2 ↦ TopologyByExample.PolishSpaces.wedge_not_hasIsolatedPoint h1 h2 h"
---
## Statement

If neither $X$ nor $Y$ [has an isolated point](../properties/has-isolated-point.md) and both [have closed points](../properties/has-closed-point.md), then their [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ has no isolated point.

## Proof

Every open neighbourhood of a point in $X \vee Y$ pulls back to a nonempty open set in at least one summand and therefore cannot be a singleton. $\blacksquare$
