---
name: 'Attaching lines reflects abelian fundamental groups'
kind: transfer
operator: attached-lines
clauses:
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
status: lean
lean: TopologyByExample.AttachedLines.abelian
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.abelian"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [abelian fundamental groups](../properties/abelian-fundamental-group.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces an isomorphism on fundamental groups at each point of $X$
and its image on the zero section. $\blacksquare$
