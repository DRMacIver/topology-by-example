---
name: "Projecting a σ-locally finite $\\pi$-base along a weakly locally compact factor"
kind: transfer
operator: product
clauses:
  - [~result.sigma-locally-finite-pi-base, ~arg2.weakly-locally-compact, arg1.sigma-locally-finite-pi-base]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_weaklyLocallyCompact
lean_proof: "fun h _ ↦ TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_weaklyLocallyCompact h"
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and $Y$ is nonempty and [weakly locally compact](../properties/weakly-locally-compact.md),
then $X$ has a σ-locally finite $\pi$-base. This also holds
with the factors exchanged.

## Proof

Choose a compact neighbourhood $K$ of a point of $Y$.
Its interior is nonempty and $K$ is
[quasi-H-closed](compact-implies-quasi-h-closed.md), so use
the [projection theorem](product-sigma-locally-finite-pi-base-somewhere-dense-quasi-h-closed.md). $\blacksquare$
