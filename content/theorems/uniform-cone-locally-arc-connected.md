---
name: Uniform-height cones preserve local arc connectedness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.locally-arc-connected, result.locally-arc-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyInjectivelyPathConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.locallyInjectivelyPathConnectedSpace"
---
## Statement

If $X$ is [locally arc connected](../properties/locally-arc-connected.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is locally arc connected.

## Proof

Every open strip $\{z \in C_u(X) : h(z) < \varepsilon\}$ is arc connected, because the radial V-paths and vertical segments used to show that [uniform-height cones are arc connected](uniform-cone-arc-connected-unconditional.md) never exceed the maximum height of their endpoints. At a positive-height point $(x, t)$, the open cylinder $X \times (0, 1]$ is locally arc connected as a product of locally arc-connected spaces. $\blacksquare$
