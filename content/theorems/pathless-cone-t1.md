---
name: Uniform cones with lexicographic height and T₁
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.t1, result.t1]
  - [~result.t1, arg1.t1]
status: lean
lean: TopologyByExample.PathlessCone.t1Space
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessCone.t1Space, fun _ ↦ TopologyByExample.PathlessCone.t1Space_of⟩"
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [T₁](../properties/t1.md) if and only if $X$ is T₁.

## Proof

*If $X$ is T₁.* The apex is closed as $h^{-1}(\{0_K\})$. Every point $(x, t)$ with $t > 0_K$ is closed in the open cylinder and bounded away from $0_K$, so its singleton is closed in $C_K(X)$.

*If $C_K(X)$ is T₁.* The top-height copy $X \times \{1_K\}$ is homeomorphic to $X$, so $X$ is T₁. $\blacksquare$
