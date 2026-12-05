---
name: A product with a nonempty indiscrete first factor is perfectly normal iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, ~arg2.perfectly-normal, result.perfectly-normal]
  - [~arg1.indiscrete, ~result.perfectly-normal, arg2.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $Y$ is.

## Proof

Exchanging the roles of $X$ and $Y$ via the coordinate swap $X \times Y \to Y \times X$, which is a homeomorphism, reduces this to the result for [a product with a nonempty indiscrete second factor](product-indiscrete-perfectly-normal.md). $\blacksquare$
