---
name: The base of a homogeneous uniform-height cone is locally connected
kind: transfer
operator: uniform-cone
clauses:
  - [~result.homogeneous, arg1.locally-connected]
status: lean
lean: TopologyByExample.UniformCone.locallyConnectedSpace_of_homogeneous
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.UniformCone.locallyConnectedSpace_of_homogeneous"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) on $X$ is
[homogeneous](../properties/homogeneous.md), then $X$ is
[locally connected](../properties/locally-connected.md).

## Proof

The apex has a neighbourhood basis of sets of height less than
$\varepsilon$. Each is path connected, since every point in it can
move straight down its spine to the apex. Homogeneity transports
such a basis to every point. Thus the cone is locally connected,
and [local connectedness passes to its base](uniform-cone-locally-connected-reflection.md).
$\blacksquare$
