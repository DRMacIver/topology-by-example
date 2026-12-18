---
name: Vanishing Euler characteristic of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.CocountableCopies.euler_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.euler_iff.mp, TopologyByExample.CocountableCopies.euler_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
if and only if $X$ does.

## Proof

The [rational homology isomorphisms](cocountable-copies-homology.md)
give the same Betti numbers in every degree. Thus any bound on the
degrees with nonzero homology, finiteness of the Betti numbers and
vanishing of their alternating sum all transfer in both directions. $\blacksquare$
