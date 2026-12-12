---
name: Density at most continuum is preserved by binary products
kind: transfer
operator: product
clauses:
  - [~arg1.density-at-most-c, ~arg2.density-at-most-c, result.density-at-most-c]
status: lean
lean: TopologyByExample.SmallDensity.prod
---
## Statement

Density at most continuum is preserved by binary products.

## Proof

Take the product of dense sets of size at most $\mathfrak c$. It is dense and has size at most $\mathfrak c^2=\mathfrak c$. $\blacksquare$
