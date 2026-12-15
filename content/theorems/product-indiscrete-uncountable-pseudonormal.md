---
name: A product with an uncountable indiscrete factor is pseudonormal
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, arg2.countable, result.pseudonormal]
  - [~arg1.indiscrete, arg1.countable, result.pseudonormal]
status: lean
lean: TopologyByExample.SatX1.countable_or_pseudonormal_prod_of_indiscrete
lean_proof: "⟨fun _ ↦ TopologyByExample.SatX1.countable_or_pseudonormal_prod_of_indiscrete, fun _ ↦ TopologyByExample.SatX1.countable_or_pseudonormal_prod_of_indiscrete_left⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and uncountable, then $X \times Y$ is [pseudonormal](../properties/pseudonormal.md), whatever the space $X$. Likewise if $X$ is indiscrete and uncountable.

## Proof

The open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$, so its closed sets are the sets $F \times Y$ with $F$ closed in $X$. Hence a nonempty closed set contains a whole fibre $\{x\} \times Y$, which is uncountable. So the only countable closed set is the empty set, and the empty set has disjoint open neighbourhoods with every set. $\blacksquare$
