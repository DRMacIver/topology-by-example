---
name: A strategically Rothberger factor preserves the Gerlits–Nagy δ property
kind: transfer
operator: product
clauses:
  - [~arg1.delta-space, ~arg2.strategically-rothberger, result.delta-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.prod_strategic
---
## Statement

If $X$ has [the Gerlits–Nagy δ property](../properties/delta-space.md) and
$Y$ is [strategically Rothberger](../properties/strategically-rothberger.md), then the
[product](../operators/product.md) $X\times Y$ has the Gerlits–Nagy δ property.
The same holds with the factors exchanged.

## Proof

If either factor is empty, the product satisfies the property vacuously.
For nonempty factors the [sum has the property](sum-strategic-delta-space.md),
so the [product does too](delta-space-product-iff-sum.md). $\blacksquare$
