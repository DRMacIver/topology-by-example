---
name: Pseudonormality with an ultraconnected factor
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg2.ultraconnected, ~arg1.pseudonormal, result.pseudonormal]
lean_proof: fun _ _ _ ↦ TopologyByExample.UltraconnectedProduct.pseudonormal
status: lean
lean: TopologyByExample.UltraconnectedProduct.pseudonormal
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md) and
[pseudonormal](../properties/pseudonormal.md). If $Y$ is
[ultraconnected](../properties/ultraconnected.md), then
$X\times Y$ is pseudonormal.

## Proof

As in the [normal case](product-alexandrov-ultraconnected-normal.md),
the projection onto $X$ sends disjoint closed sets to disjoint closed
sets. When one of the original sets is countable, so is its projection.
Separate the projections by disjoint open neighbourhoods in $X$ and
pull them back to the product.
