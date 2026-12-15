---
name: Torsion-freeness of fundamental groups of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.torsion-free-fundamental-group, result.torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.CocountableCopies.torsionFreeFundamental_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.torsionFreeFundamental_iff.mp, TopologyByExample.CocountableCopies.torsionFreeFundamental_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md)
if and only if $X$ does.

## Proof

The [central inclusion](cocountable-copies-fundamental-groups.md)
induces an isomorphism of fundamental groups at every basepoint of $X$.
Each outer point can be joined to its central mate by a path taking
the central value at time zero and the outer value at all positive
times. Change of basepoint along this path gives an isomorphic group. $\blacksquare$
