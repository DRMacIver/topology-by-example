---
name: Uniform cones with lexicographic height and T₀
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.t0, result.t0]
  - [~result.t0, arg1.t0]
status: lean
lean: TopologyByExample.PathlessCone.t0Space
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessCone.t0Space, fun _ ↦ TopologyByExample.PathlessCone.t0Space_of⟩"
---
## Statement

The [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is [T₀](../properties/t0.md) if and only if $X$ is T₀.

## Proof

*If $X$ is T₀.* Distinct points at different heights are separated by the continuous height map $h : C_K(X) \to K$, while distinct points in the open cylinder $X \times (K \setminus \{0_K\})$ are separated by an open set of the cylinder.

*If $C_K(X)$ is T₀.* The top-height copy $X \times \{1_K\}$ is homeomorphic to $X$, so $X$ is T₀. $\blacksquare$
