---
name: Pseudoradiality passes from a nonempty product to its factors
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.pseudoradial, arg1.pseudoradial]
  - [~result.pseudoradial, arg2.pseudoradial]
status: lean
lean: TopologyByExample.QuotientTests.pseudo_factors
lean_proof: "⟨fun h ↦ (TopologyByExample.QuotientTests.pseudo_factors h).1, fun h ↦ (TopologyByExample.QuotientTests.pseudo_factors h).2⟩"
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is nonempty
and [pseudoradial](../properties/pseudoradial.md), then both factors are pseudoradial.

## Proof

Pseudoradiality passes to quotients. If $q:E\to B$ is a quotient map
and $A\subseteq B$ is radially closed, so is $q^{-1}(A)$, since $q$
carries convergent well-ordered nets to convergent well-ordered nets.
When $E$ is pseudoradial, $q^{-1}(A)$ is therefore closed, so $A$ is closed.

Both projections from a nonempty product are continuous open surjections,
so the quotient argument applies to each of them. $\blacksquare$
