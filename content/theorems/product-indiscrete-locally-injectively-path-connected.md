---
name: Products with an indiscrete first factor preserve local injective path connectedness under injective path connectedness
kind: transfer
operator: product
clauses:
  - [~arg2.injectively-path-connected, ~arg2.locally-injectively-path-connected, ~arg1.indiscrete, result.locally-injectively-path-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
lean_proof: "fun _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and $Y$ is nontrivial,
[injectively path connected](../properties/injectively-path-connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md), then $X\times Y$
is locally injectively path connected.

## Proof

Apply the [result with an indiscrete second factor](product-locally-injectively-path-connected-indiscrete.md)
to $Y\times X$ and interchange coordinates. $\blacksquare$
