---
name: The product of a compact space and a paracompact space is paracompact
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg2.paracompact, result.paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_prod_of_compactSpace_left
lean_proof: "fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace_left"
---
## Statement

If $X$ is compact and $Y$ is [paracompact](../properties/paracompact.md), then $X \times Y$ is paracompact.

## Proof

The coordinate swap $X \times Y \to Y \times X$ is a homeomorphism, and [the product of a paracompact space and a compact space is paracompact](product-paracompact-compact.md), so $X \times Y$ is paracompact. $\blacksquare$
