---
name: "Projecting a σ-locally finite $\\pi$-base along a quasi-H-closed factor"
kind: transfer
operator: product
clauses:
  - [~result.sigma-locally-finite-pi-base, ~arg2.quasi-h-closed, arg1.sigma-locally-finite-pi-base]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_prod_of_quasiHClosed
---
## Statement

If the [product](../operators/product.md) $X\times Y$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and $Y$ is nonempty and [quasi-H-closed](../properties/quasi-h-closed.md),
then $X$ has a σ-locally finite $\pi$-base. This also holds
with the factors exchanged.

## Proof

Apply the [projection theorem](product-sigma-locally-finite-pi-base-somewhere-dense-quasi-h-closed.md)
with $K=Y$. $\blacksquare$
