---
name: 'The base of a space with attached lines inherits finite dimensionality'
kind: transfer
operator: attached-lines
clauses:
  - [~result.finite-dimensional, arg1.finite-dimensional]
status: lean
lean: TopologyByExample.AttachedLines.finiteDimensional
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.finiteDimensional"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [finite-dimensional](../properties/finite-dimensional.md), then so is $X$.

## Proof

The [zero section](attached-lines-zero-section.md) is closed. Extend a finite
open cover of it to an open cover of $L(X)$ by adjoining its complement
to each open extension. An open shrinking with the given order bound
restricts to one of the original cover. $\blacksquare$
