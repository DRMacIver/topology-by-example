---
name: Functional countability of a product with a separable factor
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.functionally-countable, ~arg2.separable, result.functionally-countable]
exchange: true
lean_proof: >-
  fun h k l ↦ letI := l; TopologyByExample.FunctionallyCountable.prod_separable h k
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_separable
---
## Statement

If $X$ and $Y$ are [functionally countable](../properties/functionally-countable.md) and $Y$ is
[separable](../properties/separable.md), then $X\times Y$ is functionally countable.
The same holds with the factors exchanged.

## Proof

Use the singletons of a countable dense set in $Y$. These compact sets have dense union,
so the [product theorem](functionally-countable-product-dense-compacts.md) applies. $\blacksquare$
