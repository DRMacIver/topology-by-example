---
name: A product with a nonempty indiscrete first factor is normal iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, ~arg2.normal, result.normal]
  - [~arg1.indiscrete, ~result.normal, arg2.normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.1⟩"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [normal](../properties/normal.md) if and only if $Y$ is.

## Proof

Exchanging the roles of $X$ and $Y$ via the coordinate swap $X \times Y \to Y \times X$, which is a homeomorphism, reduces this to the result for [a product with a nonempty indiscrete second factor](product-indiscrete-normal.md). $\blacksquare$
