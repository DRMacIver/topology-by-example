---
name: Wedging a connected nontrivial space with a connected space without a dispersion point is not biconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg2.connected, arg2.has-dispersion-point, ~result.biconnected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_right
lean_proof: "fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_right hnd hb"
---
## Statement

Let $X$ and $Y$ be [connected](../properties/connected.md) spaces that each
[have a closed point](../properties/has-closed-point.md), with $X$ having at
least two points. If $Y$ has no
[dispersion point](../properties/has-dispersion-point.md), then the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is not
[biconnected](../properties/biconnected.md).

## Proof

Symmetric to the left-summand case: $Y \setminus \{y_0\}$ contains a
nondegenerate connected subset disjoint from the nondegenerate connected image
of $X$ in $X \vee Y$.
