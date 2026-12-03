---
name: Uniform-height cones and countable metacompactness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.UniformCone.countablyMetacompactSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace, fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [countably metacompact](../properties/countably-metacompact.md) if and only if $X$ is countably metacompact.

## Proof

*If $X$ is countably metacompact.* The apex and the closed slabs $X \times [1/(n + 1), 1]$ for $n \in \mathbb{N}$ form a countable closed cover of $C_u(X)$. Each slab is the product of $X$ with a compact interval and is therefore [countably metacompact](product-countably-metacompact-compact-factor.md), so $C_u(X)$ is countably metacompact.

*If $C_u(X)$ is countably metacompact.* The copy $X \times \{1\}$ is a closed subspace homeomorphic to $X$, so $X$ is countably metacompact. $\blacksquare$
