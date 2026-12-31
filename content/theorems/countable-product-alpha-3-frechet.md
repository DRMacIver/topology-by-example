---
name: 'Fréchet–Urysohn products with at most one exceptional $\alpha_4$ factor'
kind: general
concerns:
  properties: [alpha-3, alpha-4, frechet-urysohn, strongly-frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.strong_pi_except
---
## Statement

Suppose every finite subproduct of a countable family is
[Fréchet–Urysohn](../properties/frechet-urysohn.md). If the factors
have [$\alpha_3$](../properties/alpha-3.md), except possibly for
one which has [$\alpha_4$](../properties/alpha-4.md), the full
product is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

The product of the $\alpha_3$ factors has $\alpha_3$ by
[countable productivity](countable-products-alpha-2-3.md). Hence it
has $\alpha_4$ and [keeps $\alpha_4$ on multiplication by the
exceptional factor](product-alpha-3-alpha-4.md) if present.
Apply the [finite subproduct test](countable-product-alpha-4-frechet.md).
$\blacksquare$
