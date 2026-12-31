---
name: 'Compact generation with a regular ω-bounded factor and a countably tight factor'
kind: transfer
operator: product
clauses:
  - [~arg1.regular, ~arg1.omega-bounded, ~arg1.k1-space, ~arg2.k2-space, ~arg2.countable-tightness, result.k2-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.generated_tight
lean_proof: >-
  fun _ h _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.generated_tight h
---
## Statement

Suppose $X$ is a [regular](../properties/regular.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[$k_1$-space](../properties/k1-space.md) and $Y$ is a
[$k_2$-space](../properties/k2-space.md) of
[countable tightness](../properties/countable-tightness.md).
Then $X\times Y$ is a $k_2$-space.

## Proof

The space $Y$ is a [$k_1$-space](k2-space-implies-k1-space.md),
so [the product is a $k_1$-space](product-k1-regular-omega-bounded-tight.md).
Since $X$ is preregular and $Y$ is compactly generated, the
[compact projection argument](product-k1-k2-compact-projections.md)
gives compact generation of $X\times Y$. $\blacksquare$
