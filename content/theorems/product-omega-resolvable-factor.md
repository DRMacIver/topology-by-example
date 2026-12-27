---
name: "A product with an ω-resolvable factor"
kind: transfer
operator: product
clauses:
  - [~arg1.omega-resolvable, result.omega-resolvable]
exchange: true
status: lean
lean: TopologyByExample.OmegaResolvableSpace.prod_left
---
## Statement

If either $X$ or $Y$ is [ω-resolvable](../properties/omega-resolvable.md),
then the [product](../operators/product.md) $X\times Y$ is ω-resolvable.

## Proof

Both projections are open. Apply the
[open map theorem](open-map-omega-resolvable-preimage.md)
to the projection onto the ω-resolvable factor. $\blacksquare$
