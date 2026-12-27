---
name: 'A σ-locally finite $\pi$-base descends past a factor with an isolated point'
kind: transfer
operator: product
clauses:
  - [~result.sigma-locally-finite-pi-base, ~arg2.has-isolated-point, arg1.sigma-locally-finite-pi-base]
exchange: true
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_isolated
lean_proof: "fun h _ ↦ TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_isolated h"
---
## Statement

Suppose [the product](../operators/product.md) $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and $Y$ [has an isolated point](../properties/has-isolated-point.md).
Then $X$ has a σ-locally finite $\pi$-base. The same holds with
the factors exchanged.

## Proof

An isolated singleton is a countable set with nonempty interior. Apply the
[section argument](product-sigma-locally-finite-pi-base-sections.md). $\blacksquare$
