---
name: Finite generation of total homology of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~arg1.finitely-generated-homology, result.finitely-generated-homology]
status: lean
lean: TopologyByExample.CocountableCopies.fg_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.fg_iff.mp, TopologyByExample.CocountableCopies.fg_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if $X$ does.

## Proof

The [integral homology isomorphisms](cocountable-copies-homology.md)
preserve finite generation in each degree and give the same degrees of
vanishing in both spaces. $\blacksquare$
