---
name: 'Fréchet–Urysohn $k_1$-products of an $\alpha_3$ space and a $k_1$-Hausdorff space of pointwise countable type'
kind: transfer
operator: product
clauses:
  - [~arg1.frechet-urysohn, ~arg1.k1-hausdorff, ~arg1.pointwise-countable-type, ~arg2.frechet-urysohn, ~arg2.alpha-3, ~result.k1-space, result.frechet-urysohn]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet_coherent
lean_proof: >-
  fun _ _ h _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.frechet_coherent h
---
## Statement

Let $X,Y$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md)
spaces. Suppose $X$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md)
and of [pointwise countable type](../properties/pointwise-countable-type.md),
and $Y$ has [$\alpha_3$](../properties/alpha-3.md).
If $X\times Y$ is a [$k_1$-space](../properties/k1-space.md), it is
Fréchet–Urysohn.

## Proof

The product is [sequential](product-sequential-k1-test.md).
Each compact subspace $K$ of $X$ is Hausdorff and inherits
the Fréchet–Urysohn property. Thus $K\times Y$ is
[Fréchet–Urysohn](product-alpha-3-frechet-regular-countably-compact.md).
Apply the [compact test in the first factor](product-frechet-pointwise-compact-test.md).
$\blacksquare$
