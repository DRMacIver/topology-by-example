---
name: 'A σ-locally finite $\pi$-base descends past a nonempty separable factor'
kind: transfer
operator: product
clauses:
  - [~result.sigma-locally-finite-pi-base, ~arg2.separable, arg1.sigma-locally-finite-pi-base]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_separable
lean_proof: "fun h _ ↦ TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_separable h"
---
## Statement

Suppose [the product](../operators/product.md) $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and $Y$ is nonempty and [separable](../properties/separable.md).
Then $X$ has a σ-locally finite $\pi$-base. The same holds with
the factors exchanged.

## Proof

A countable dense subset of $Y$ has closure $Y$, with nonempty
interior. Apply the
[section argument](product-sigma-locally-finite-pi-base-sections.md). $\blacksquare$
