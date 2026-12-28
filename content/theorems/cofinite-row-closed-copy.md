---
name: Diagonals and open refinements on the original copy in a cofinite row extension
kind: transfer
operator: cofinite-row
clauses:
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~result.submetacompact, arg1.submetacompact]
status: lean
lean: TopologyByExample.CofiniteRow.gdeltaDiagonal
lean_proof: >-
  ⟨TopologyByExample.CofiniteRow.gdeltaDiagonal,
   fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.submetacompact⟩
---
## Statement

If the [cofinite row extension](../operators/cofinite-row.md)
of $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
or is [submetacompact](../properties/submetacompact.md), then $X$
has the corresponding property.

## Proof

Intersecting the open sets defining the diagonal with $X^2$
gives the diagonal of $X$ as a countable intersection of open sets.

Given an open cover of $X$, extend its members to open sets in
the extension and add the open row. Restrict a sequence of open
refinements witnessing submetacompactness to $X$, discarding empty
traces. The new covers refine the original cover, and finite
multiplicity at a point persists upon restriction. $\blacksquare$
