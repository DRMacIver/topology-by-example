---
name: Products with an indiscrete first factor preserve local injective path connectedness under T₁ connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, ~arg2.t1, ~arg2.connected, ~arg2.locally-injectively-path-connected, result.locally-injectively-path-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md), and $Y$ is nontrivial, [T₁](../properties/t1.md), [connected](../properties/connected.md) and [locally injectively path connected](../properties/locally-injectively-path-connected.md), then $X \times Y$ is locally injectively path connected.

## Proof

Coordinate interchange is a homeomorphism between $X \times Y$ and $Y \times X$, and [$Y \times X$ is locally injectively path connected](product-locally-injectively-path-connected-t1-connected-indiscrete.md). $\blacksquare$
