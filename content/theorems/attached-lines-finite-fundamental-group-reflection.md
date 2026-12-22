---
name: 'Attaching lines reflects finite fundamental groups'
kind: transfer
operator: attached-lines
clauses:
  - [~result.finite-fundamental-group, arg1.finite-fundamental-group]
status: lean
lean: TopologyByExample.AttachedLines.finitePiOne
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.finitePiOne"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [finite fundamental groups](../properties/finite-fundamental-group.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces an isomorphism on fundamental groups at each point of $X$
and its image on the zero section. $\blacksquare$
