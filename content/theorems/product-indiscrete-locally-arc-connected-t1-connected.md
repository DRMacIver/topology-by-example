---
name: Products with an indiscrete first factor preserve local arc connectedness under T₁ connectedness
kind: transfer
operator: product
clauses:
  - [~arg1.indiscrete, ~arg2.t1, ~arg2.connected, ~arg2.locally-arc-connected, result.locally-arc-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md), and $Y$ is nontrivial, [T₁](../properties/t1.md), [connected](../properties/connected.md) and [locally arc connected](../properties/locally-arc-connected.md), then $X \times Y$ is locally arc connected.

## Proof

Coordinate interchange is a homeomorphism between $X \times Y$ and $Y \times X$, and [$Y \times X$ is locally arc connected](product-locally-arc-connected-t1-connected-indiscrete.md). $\blacksquare$
