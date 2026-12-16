---
name: An indiscrete space times a nontrivial injectively path connected space is injectively path connected
kind: transfer
operator: product
clauses:
  - [~arg2.injectively-path-connected, ~arg1.indiscrete, result.injectively-path-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod
lean_proof: "fun _ _ ↦ TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and $Y$ is
[injectively path connected](../properties/injectively-path-connected.md) with at least two points,
then $X\times Y$ is injectively path connected.

## Proof

By the [product theorem with an indiscrete second factor](product-injectively-path-connected-indiscrete.md),
$Y\times X$ is injectively path connected. Interchanging coordinates is a homeomorphism,
so $X\times Y$ is injectively path connected. $\blacksquare$
