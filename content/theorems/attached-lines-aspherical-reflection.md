---
name: 'The base of a space with attached lines inherits asphericity'
kind: transfer
operator: attached-lines
clauses:
  - [~result.aspherical, arg1.aspherical]
status: lean
lean: TopologyByExample.AttachedLines.aspherical
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.aspherical"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [aspherical](../properties/aspherical.md), then so is $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces an isomorphism on all higher homotopy groups at each point of $X$
and its image on the zero section. $\blacksquare$
