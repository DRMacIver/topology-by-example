---
name: Uniform-height cones preserve local injective path connectedness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.locally-injectively-path-connected, result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyInjectivelyPathConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.UniformCone.locallyInjectivelyPathConnectedSpace"
---
## Statement

If $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is locally injectively path connected.

## Proof

Every open strip $\{z \in C_u(X) : h(z) < \varepsilon\}$ is injectively path connected, because the radial V-paths and vertical segments used to show that [uniform-height cones are injectively path connected](uniform-cone-injectively-path-connected-unconditional.md) never exceed the maximum height of their endpoints. At a positive-height point $(x, t)$, the open cylinder $X \times (0, 1]$ is locally injectively path connected as a product of locally injectively path connected spaces. $\blacksquare$
