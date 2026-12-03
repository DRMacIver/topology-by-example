---
name: Uniform-height cones and T₀
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.t0, result.t0]
  - [~result.t0, arg1.t0]
status: lean
lean: TopologyByExample.UniformCone.t0Space
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.t0Space, fun _ ↦ TopologyByExample.UniformCone.t0Space_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Distinct points of $C_u(X)$ at different heights are separated by the continuous height function $h : C_u(X) \to I$, while distinct points $(x, t)$ and $(y, t)$ in the open cylinder $X \times (0, 1]$ are separated by an open set of $X \times (0, 1]$.

*If $C_u(X)$ is T₀.* The copy $X \times \{1\}$ is a subspace homeomorphic to $X$, so $X$ is T₀. $\blacksquare$
