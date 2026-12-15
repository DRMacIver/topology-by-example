---
name: An indiscrete space times a nontrivial arc connected space is arc connected
kind: transfer
operator: product
clauses:
  - [~arg2.arc-connected, ~arg1.indiscrete, result.arc-connected]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod
lean_proof: "fun _ _ ↦ TopologyByExample.injectivelyPathConnectedSpace_indiscrete_prod"
---
## Statement

If $X$ is [indiscrete](../properties/indiscrete.md) and $Y$ is
[arc connected](../properties/arc-connected.md) with at least two points,
then $X\times Y$ is arc connected.

## Proof

By the [product theorem with an indiscrete second factor](product-arc-connected-indiscrete.md),
$Y\times X$ is arc connected. Interchanging coordinates is a homeomorphism,
so $X\times Y$ is arc connected. $\blacksquare$
