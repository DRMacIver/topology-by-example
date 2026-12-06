---
name: Uniform-height cones reflect the Fréchet–Urysohn property
kind: transfer
operator: uniform-cone
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_frechetUrysohn_mp
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_frechetUrysohn_mp"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is Fréchet–Urysohn.

## Proof

The subspace $X \times \{1\} \subseteq C_u(X)$ is homeomorphic to $X$, and the Fréchet–Urysohn property is hereditary. $\blacksquare$
