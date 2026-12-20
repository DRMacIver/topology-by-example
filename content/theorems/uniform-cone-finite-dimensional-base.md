---
name: Finite dimension of the base of a uniform-height cone
kind: transfer
operator: uniform-cone
clauses:
  - [~result.finite-dimensional, arg1.finite-dimensional]
status: lean
lean: TopologyByExample.UniformCone.finiteDimensional_base
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.UniformCone.finiteDimensional_base"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) on $X$ is
[finite-dimensional](../properties/finite-dimensional.md), so is $X$.

## Proof

The copy of $X$ at height one is closed. A finite open cover of this
copy extends to an open cover of the cone by taking ambient open sets
and adding the complement of the copy. Restrict an open shrinking of bounded
order back to the copy to obtain the same dimension bound. $\blacksquare$
