---
name: Uniform-height cones over Hausdorff spaces are injectively path connected
kind: transfer
operator: uniform-cone
clauses:
- - ~arg1.t2
  - result.injectively-path-connected
lean_proof: fun h ↦ by let := h; exact TopologyByExample.UniformCone.injectivelyPathConnectedSpace
lean: TopologyByExample.UniformCone.injectivelyPathConnectedSpace
status: lean
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over a Hausdorff space is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

If $X$ is Hausdorff, then $C_u(X)$ is [Hausdorff](uniform-cone-t2.md) and [path connected](uniform-cone-path-connected.md), and is therefore injectively path connected since [Hausdorff path-connected spaces are injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md). $\blacksquare$
