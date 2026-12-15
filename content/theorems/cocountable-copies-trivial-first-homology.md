---
name: Triviality of first homology of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.trivial-first-homology, result.trivial-first-homology]
status: lean
lean: TopologyByExample.CocountableCopies.trivialFirst_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.trivialFirst_iff.mp, TopologyByExample.CocountableCopies.trivialFirst_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [trivial first homology](../properties/trivial-first-homology.md)
if and only if $X$ does.

## Proof

The central inclusion induces an
[isomorphism](cocountable-copies-homology.md) in degree one with
integer coefficients, so either both groups vanish or neither does. $\blacksquare$
