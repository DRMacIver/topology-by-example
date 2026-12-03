---
name: Wedging a connected space without a dispersion point with a connected nontrivial space is not biconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg2.connected, arg1.has-dispersion-point, ~result.biconnected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_left
lean_proof: "fun hX hY hc1 hc2 hb ↦ by by_contra hnd; let := hX; let := hY; let := hc1; let := hc2; exact TopologyByExample.ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_left hnd hb"
---
## Statement

Let $X$ and $Y$ be [connected](../properties/connected.md) spaces that each
[have a closed point](../properties/has-closed-point.md), with $Y$ having at
least two points. If $X$ has no
[dispersion point](../properties/has-dispersion-point.md), then the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is not
[biconnected](../properties/biconnected.md).

## Proof

Because the chosen basepoint $x_0 \in X$ is not a dispersion point of $X$, its
complement $X \setminus \{x_0\}$ contains a connected subset $C$ with at least
two points. The image of $C$ and the image of $Y$ are then two disjoint
connected subsets of $X \vee Y$, each having at least two points, so $X \vee Y$
is not biconnected.
