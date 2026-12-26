---
name: Functional countability of a product with a σ-compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.functionally-countable, ~arg2.sigma-compact, result.functionally-countable]
exchange: true
lean_proof: >-
  fun h k l ↦ letI := l; TopologyByExample.FunctionallyCountable.prod_sigmaCompact h k
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_sigmaCompact
---
## Statement

If $X$ and $Y$ are [functionally countable](../properties/functionally-countable.md) and $Y$ is
[σ-compact](../properties/sigma-compact.md), then $X\times Y$ is functionally countable.
The same holds with the factors exchanged.

## Proof

Take a countable compact cover of $Y$. These compact sets have dense union,
so the [product theorem](functionally-countable-product-dense-compacts.md) applies. $\blacksquare$
