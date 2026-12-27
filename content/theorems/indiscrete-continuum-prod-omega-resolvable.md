---
name: "The continuum indiscrete product is ω-resolvable"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [result.omega-resolvable]
status: lean
lean: TopologyByExample.OmegaResolvableSpace.prod_indiscrete
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md)
is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Apply the [product theorem](product-omega-resolvable-factor.md)
to the [infinite indiscrete factor](infinite-indiscrete-imply-omega-resolvable.md). $\blacksquare$
