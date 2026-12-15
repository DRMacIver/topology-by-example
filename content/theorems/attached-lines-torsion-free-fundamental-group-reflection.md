---
name: 'Attaching lines reflects torsion-free fundamental groups'
kind: transfer
operator: attached-lines
clauses:
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.AttachedLines.torsionFreePiOne
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.torsionFreePiOne"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces an isomorphism on fundamental groups at each point of $X$
and its image on the zero section. $\blacksquare$
