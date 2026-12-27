---
name: A strategically Menger factor preserves the Hurewicz property in all finite powers
kind: transfer
operator: product
clauses:
  - [~arg1.omega-hurewicz, ~arg2.strategically-menger, result.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.prod_strategic
---
## Statement

If $X$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) and
$Y$ is [strategically Menger](../properties/strategically-menger.md), then the
[product](../operators/product.md) $X\times Y$ has the Hurewicz property in all finite powers.
The same holds with the factors exchanged.

## Proof

If either factor is empty, the product satisfies the property vacuously.
For nonempty factors the [sum has the property](sum-strategic-omega-hurewicz.md),
so the [product does too](omega-hurewicz-product-iff-sum.md). $\blacksquare$
