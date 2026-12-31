---
name: 'Three sufficient conditions for Fréchet–Urysohn products of $\alpha_3$ spaces'
kind: general
concerns:
  properties: [alpha-3, frechet-urysohn, strongly-frechet-urysohn, core-compact, regular, countably-compact, r1, pointwise-countable-type]
  operators: [countable-power, product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.strong_mixed
---
## Statement

Let $(X_i)$ be a countable family of
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces with
[$\alpha_3$](../properties/alpha-3.md). Suppose each $X_i$ satisfies
at least one of the following conditions.

* It is [core-compact](../properties/core-compact.md).
* It is [regular](../properties/regular.md) and [countably compact](../properties/countably-compact.md).
* It is [$R_1$](../properties/r1.md) and of [pointwise countable type](../properties/pointwise-countable-type.md).

Then $\prod_i X_i$ is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

By [productivity of $\alpha_3$](countable-products-alpha-2-3.md),
every finite subproduct has $\alpha_3$. It is Fréchet–Urysohn
by induction. Start with a one-point space and apply the product
theorem for the new factor at each step, using the
[core-compact](product-alpha-3-frechet-core-compact.md),
[regular countably compact](product-alpha-3-frechet-regular-countably-compact.md)
or [preregular pointwise countable type](product-alpha-3-frechet-r1-pointwise-countable-type.md)
case. Now apply the [finite subproduct test](countable-product-alpha-3-frechet.md).
$\blacksquare$
