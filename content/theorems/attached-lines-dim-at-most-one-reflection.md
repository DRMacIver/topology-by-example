---
name: 'Attaching lines reflects covering dimension at most one'
kind: transfer
operator: attached-lines
clauses:
  - [~result.dim-at-most-one, arg1.dim-at-most-one]
status: lean
lean: TopologyByExample.AttachedLines.dimAtMostOne
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.dimAtMostOne"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [covering dimension at most one](../properties/dim-at-most-one.md), then so does $X$.

## Proof

Extend a finite open cover of the [closed zero section](attached-lines-zero-section.md)
to an open cover of $L(X)$ by adding the complement of the section to
each open extension. Restricting an open shrinking of multiplicity at
most two gives the required shrinking on the section. $\blacksquare$
