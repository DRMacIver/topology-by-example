---
name: Uniform-height cones preserve local path connectedness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.locally-path-connected, result.locally-path-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyPathConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.locallyPathConnectedSpace"
---
## Statement

If $X$ is [locally path connected](../properties/locally-path-connected.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is locally path connected.

## Proof

Every open strip $\{z \in C_u(X) : h(z) < \varepsilon\}$ is path connected through the apex, giving a neighbourhood base of open path-connected sets at the apex. At a positive-height point $(x, t)$, the open cylinder $X \times (0, 1]$ is locally path connected as a product of locally path-connected spaces. $\blacksquare$
