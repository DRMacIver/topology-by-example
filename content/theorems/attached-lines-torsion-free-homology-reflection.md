---
name: 'Attaching lines reflects torsion-free homology'
kind: transfer
operator: attached-lines
clauses:
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
status: lean
lean: TopologyByExample.AttachedLines.torsionFree
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [torsion-free homology](../properties/torsion-free-homology.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces isomorphisms of integral homology groups in every degree. $\blacksquare$
