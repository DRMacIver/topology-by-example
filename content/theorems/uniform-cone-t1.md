---
name: Uniform-height cones and T₁
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.t1, result.t1]
  - [~result.t1, arg1.t1]
status: lean
lean: TopologyByExample.UniformCone.t1Space
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.t1Space, fun _ ↦ TopologyByExample.UniformCone.t1Space_of⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

*If $X$ is T₁.* The apex is closed as $h^{-1}(\{0\})$. Every point $(x, t)$ of positive height is closed in the cylinder $X \times (0, 1]$ and bounded away from height $0$, so its singleton is closed in $C_u(X)$.

*If $C_u(X)$ is T₁.* The copy $X \times \{1\}$ is a subspace homeomorphic to $X$, so $X$ is T₁. $\blacksquare$
