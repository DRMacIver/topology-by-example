---
name: 'Attaching lines reflects finitely generated fundamental groups'
kind: transfer
operator: attached-lines
clauses:
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.AttachedLines.fgPiOne
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.fgPiOne"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces an isomorphism on fundamental groups at each point of $X$
and its image on the zero section. $\blacksquare$
