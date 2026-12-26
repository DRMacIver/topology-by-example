---
name: "Pseudoradiality at the base of a uniform-height cone"
kind: transfer
operator: uniform-cone
clauses:
  - [~result.pseudoradial, arg1.pseudoradial]
status: lean
lean: TopologyByExample.UniformCone.pseudo
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.UniformCone.pseudo"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) on $X$ is
[pseudoradial](../properties/pseudoradial.md), then so is $X$.

## Proof

The height-one copy of $X$ is closed, so
[closed heredity](closed-subspace-pseudoradial.md) applies. $\blacksquare$
