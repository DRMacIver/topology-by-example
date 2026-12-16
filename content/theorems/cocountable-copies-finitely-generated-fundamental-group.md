---
name: Finite generation of fundamental groups of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~arg1.finitely-generated-fundamental-group, result.finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.CocountableCopies.fgFundamental_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.fgFundamental_iff.mp, TopologyByExample.CocountableCopies.fgFundamental_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
if and only if $X$ does.

## Proof

The [central inclusion](cocountable-copies-fundamental-groups.md)
induces an isomorphism of fundamental groups at every basepoint of $X$.
Each outer point can be joined to its central mate by a path taking
the central value at time zero and the outer value at all positive
times. Change of basepoint along this path gives an isomorphic group. $\blacksquare$
