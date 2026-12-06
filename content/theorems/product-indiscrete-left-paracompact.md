---
name: A product with a nonempty indiscrete first factor is paracompact iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, ~arg2.paracompact, result.paracompact]
  - [~arg1.indiscrete, ~result.paracompact, arg2.paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology_left.1⟩"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [paracompact](../properties/paracompact.md) if and only if $Y$ is.

## Proof

Exchanging the roles of $X$ and $Y$ via the coordinate swap $X \times Y \to Y \times X$, which is a homeomorphism, reduces this to the result for [a product with a nonempty indiscrete second factor](product-indiscrete-paracompact.md). $\blacksquare$
