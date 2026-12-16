---
name: Torsion-freeness of homology of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.torsion-free-homology, result.torsion-free-homology]
status: lean
lean: TopologyByExample.CocountableCopies.torsionFree_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.torsionFree_iff.mp, TopologyByExample.CocountableCopies.torsionFree_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [torsion-free homology](../properties/torsion-free-homology.md)
if and only if $X$ does.

## Proof

The central inclusion induces an [isomorphism](cocountable-copies-homology.md)
on integral homology in every degree. This identifies the torsion
subgroups. $\blacksquare$
