---
name: A strategically Rothberger factor preserves the γ property
kind: transfer
operator: product
clauses:
  - [~arg1.gamma-space, ~arg2.strategically-rothberger, result.gamma-space]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.prod_strategic
---
## Statement

If $X$ has [the γ property](../properties/gamma-space.md) and
$Y$ is [strategically Rothberger](../properties/strategically-rothberger.md), then the
[product](../operators/product.md) $X\times Y$ has the γ property.
The same holds with the factors exchanged.

## Proof

If either factor is empty, the product satisfies the property vacuously.
For nonempty factors the [sum has the property](sum-strategic-gamma-space.md),
so the [product does too](gamma-space-product-iff-sum.md). $\blacksquare$
