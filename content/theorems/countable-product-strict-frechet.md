---
name: 'Testing strict Fréchet–Urysohn selection on finite subproducts'
kind: general
concerns:
  properties: [alpha-2, strictly-frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.strict_of_finite_subproducts
---
## Statement

If every finite subproduct of a countable family is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md),
so is the full product.

## Proof

In particular each factor has
[$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
By [countable productivity](countable-products-alpha-2-3.md)
the full product has $\alpha_2$, hence $\alpha_4$. The finite
subproducts are Fréchet–Urysohn, so
[the full product is Fréchet–Urysohn](countable-product-alpha-4-frechet.md).
Together with $\alpha_2$ this gives
[strict selection](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
$\blacksquare$
