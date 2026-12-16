---
name: Products with an indiscrete first factor preserve local arc connectedness under arc connectedness
kind: transfer
operator: product
clauses:
  - [~arg2.arc-connected, ~arg2.locally-arc-connected, ~arg1.indiscrete, result.locally-arc-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
lean_proof: "fun _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and $Y$ is nontrivial,
[arc connected](../properties/arc-connected.md) and
[locally arc connected](../properties/locally-arc-connected.md), then $X\times Y$
is locally arc connected.

## Proof

Apply the [result with an indiscrete second factor](product-locally-arc-connected-indiscrete.md)
to $Y\times X$ and interchange coordinates. $\blacksquare$
