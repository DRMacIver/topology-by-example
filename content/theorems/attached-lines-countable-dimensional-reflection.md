---
name: 'The base of a space with attached lines inherits countable dimensionality'
kind: transfer
operator: attached-lines
clauses:
  - [~result.countable-dimensional, arg1.countable-dimensional]
status: lean
lean: TopologyByExample.AttachedLines.countableDimensional
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.countableDimensional"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [countable-dimensional](../properties/countable-dimensional.md), then so is $X$.

## Proof

Intersect the countably many zero-dimensional subspaces covering $L(X)$
with the [zero section](attached-lines-zero-section.md). These intersections
are zero-dimensional and cover the copy of $X$. $\blacksquare$
