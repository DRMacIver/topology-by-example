---
name: The δ property and a countable factor
kind: transfer
operator: product
clauses:
  - [~arg1.delta-space, ~arg2.countable, result.delta-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.prod_countable
---
## Statement

If $X$ has [the Gerlits–Nagy δ property](../properties/delta-space.md) and $Y$ is [countable](../properties/countable.md),
then $X\times Y$ has the same property. The same holds with the factors exchanged.

## Proof

The maps $x\mapsto(x,y)$ for $y\in Y$ are continuous and their ranges
cover the product. Apply [preservation under countably many images](delta-space-countable-images.md). $\blacksquare$
