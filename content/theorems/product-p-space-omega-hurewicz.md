---
name: Hurewicz finite powers and a Lindelöf P-space factor
kind: transfer
operator: product
clauses:
  - [~arg1.omega-hurewicz, ~arg2.p-space, ~arg2.lindelof, result.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.prod_pSpace
---
## Statement

Let $X$ have [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) and let $Y$ be a
[Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md).
Then $X\times Y$ has the Hurewicz property in all finite powers. The same holds with the factors exchanged.

## Proof

Regroup the coordinates of $(X\times Y)^k$ as $X^k\times Y^k$.
The second factor is [Lindelöf](p-space-lindelof-finite-products.md)
and is a [P-space](product-p-space.md) by induction.
The [product theorem for the Hurewicz property](product-p-space-hurewicz.md)
applies to these two powers. $\blacksquare$
