---
name: Uniform-height cones reflect radiality
kind: transfer
operator: uniform-cone
clauses:
  - [~result.radial, arg1.radial]
status: lean
lean: TopologyByExample.CompactHausdorff.uniformCone_radial_mp
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.CompactHausdorff.uniformCone_radial_mp"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [radial](../properties/radial.md), then $X$ is radial.

## Proof

The subspace $X \times \{1\} \subseteq C_u(X)$ is homeomorphic to $X$, and radiality is hereditary. $\blacksquare$
