---
name: Properties inherited by the original space after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [~result.alpha-4, arg1.alpha-4]
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~result.submetacompact, arg1.submetacompact]
status: lean
lean: TopologyByExample.CofiniteLayer.alphaFour
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.alphaFour,
   TopologyByExample.CofiniteLayer.gdeltaDiagonal,
   TopologyByExample.CofiniteLayer.submetacompact⟩
---
## Statement

The original space $X$ inherits
[$\alpha_4$](../properties/alpha-4.md), a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) and
[submetacompactness](../properties/submetacompact.md) from its
[countable cofinite layer extension](../operators/countable-cofinite-layer.md)
whenever the extension has the corresponding property.

## Proof

A countably infinite subset of $X$ converges to a given $x\in X$
in $X$ exactly when it does so in the extension. Since a witness
to $\alpha_4$ is drawn from the union of the given sets, it stays in $X$.

Restricting a $G_\delta$ representation of the diagonal to $X^2$
gives such a representation for the diagonal of $X$.

Lift the members of an open cover of $X$ to open sets with the
prescribed traces, and include the open added layer. Restricting a
sequence of open refinements to $X$ and discarding empty traces
then gives open refinements of the original cover. Finite
multiplicity at any point persists under restriction. $\blacksquare$
