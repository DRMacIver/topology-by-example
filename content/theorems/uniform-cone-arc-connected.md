---
name: Uniform-height cones over Hausdorff spaces are arc connected
kind: transfer
operator: uniform-cone
clauses:
- - ~arg1.t2
  - result.arc-connected
lean_proof: fun h ↦ by let := h; exact TopologyByExample.UniformCone.injectivelyPathConnectedSpace
lean: TopologyByExample.UniformCone.injectivelyPathConnectedSpace
status: lean
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a Hausdorff space is [arc connected](../properties/arc-connected.md).

## Proof

If $X$ is Hausdorff, then $C_u(X)$ is [Hausdorff](uniform-cone-t2.md) and [path connected](uniform-cone-path-connected.md), and is therefore arc connected since [Hausdorff path-connected spaces are arc connected](hausdorff-path-connected-implies-arc-connected.md). $\blacksquare$
