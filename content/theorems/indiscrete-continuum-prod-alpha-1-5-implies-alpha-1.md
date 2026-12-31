---
name: 'The continuum indiscrete product with $\alpha_{1.5}$ forces $\alpha_1$'
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~result.alpha-1-5, arg1.alpha-1]
status: lean
lean: TopologyByExample.Alpha.one_of_half_prod_indiscrete
lean_proof: TopologyByExample.Alpha.one_of_half_prod_indiscrete (Y := TopologyByExample.IndiscreteReal)
---
## Statement

If the [continuum indiscrete product](../operators/indiscrete-continuum-prod.md)
of $X$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md), then $X$ has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The indiscrete factor has $\mathfrak c$ points, so it contains a sequence
of distinct points converging to any one of them. Apply the
[product theorem for a factor with a convergent sequence](product-alpha-1-5-convergent-sequence.md).
$\blacksquare$
