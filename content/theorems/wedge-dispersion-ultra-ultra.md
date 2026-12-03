---
name: Closed-point wedges of ultraconnected and ultraconnected dispersion-point spaces have a dispersion point
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.ultraconnected, ~arg2.ultraconnected, ~arg1.has-dispersion-point, ~arg2.has-dispersion-point, result.has-dispersion-point]
status: lean
lean: TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_ultraconnected_ultraconnected
lean_proof: "fun hX hY h1 h2 hd1 hd2 ↦ by let := hX; let := hY; let := h1; let := h2; let := hd1; let := hd2; exact TopologyByExample.ClosedPointWedge.hasDispersionPoint_of_ultraconnected_ultraconnected"
---
## Statement

If $X$ is [ultraconnected](../properties/ultraconnected.md) and $Y$ is [ultraconnected](../properties/ultraconnected.md),
both [have a closed point](../properties/has-closed-point.md), and both have a
[dispersion point](../properties/has-dispersion-point.md), then their
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ also has a
dispersion point.

## Proof

Every T₁ space with a dispersion point and every ultraconnected space with a
closed point and a dispersion point admits a closed dispersion point. By
definition, the closed-point wedge identifies those closed dispersion points
into the glued point $g$. Its complement in $X \vee Y$ is the disjoint union of
the two open totally disconnected complements $X \setminus \{x_0\}$ and
$Y \setminus \{y_0\}$, hence is totally disconnected.
