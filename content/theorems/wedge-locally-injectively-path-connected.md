---
name: Closed-point wedges and locally injectively path connected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.locally-injectively-path-connected, ~arg2.locally-injectively-path-connected, result.locally-injectively-path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-injectively-path-connected, arg1.locally-injectively-path-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.locally-injectively-path-connected, arg2.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyInjectivelyPathConnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md) if and only if both $X$ and $Y$ are locally injectively path connected.

## Proof

An open injectively path connected neighbourhood $V$ of the glued point is itself a closed-point wedge of its preimages in $X$ and $Y$, so both preimages are injectively path connected; away from the glued point, any injectively path connected neighbourhood inside $X \setminus \{x_0\}$ projects homeomorphically to $X$. The converse builds open injectively path connected neighbourhoods at the glued point as wedges of open injectively path connected neighbourhoods in $X$ and $Y$, and away from the glued point inside the open complements of the closed basepoints.
