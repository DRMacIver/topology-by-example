---
name: The γ property in $F_\sigma$ subspaces
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_isGδ_compl
---
## Statement

Every $F_\sigma$ subspace of a [γ-space](../properties/gamma-space.md)
is a γ-space.

## Proof

Write the subspace as a countable union of closed sets.
The finite initial unions are [closed subspaces](gamma-space-inducing-closed-range.md)
of the original space and hence have the γ property.
Apply the [increasing union theorem](gamma-increasing-unions.md)
to these initial unions. $\blacksquare$
