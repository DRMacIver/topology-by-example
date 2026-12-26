---
name: The γ property and a countable factor
kind: transfer
operator: product
clauses:
  - [~arg1.gamma-space, ~arg2.countable, result.gamma-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.prod_countable
---
## Statement

If $X$ has [the Gerlits–Nagy γ property](../properties/gamma-space.md) and $Y$ is [countable](../properties/countable.md),
then $X\times Y$ has the same property. The same holds with the factors exchanged.

## Proof

The maps $x\mapsto(x,y)$ for $y\in Y$ are continuous and their ranges
cover the product. Apply [preservation under countably many images](gamma-space-countable-images.md). $\blacksquare$
