---
name: 'The double-power-continuum indiscrete product is resolvable'
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [result.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.prod_indiscrete
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md)
$X\times I_{2^{2^{\mathfrak c}}}$ is [resolvable](../properties/resolvable.md).

## Proof

The indiscrete factor has two distinct points, each of which forms a
dense singleton. Thus it is [resolvable](nondegenerate-indiscrete-implies-resolvable.md),
which suffices for [the product](product-resolvable-factor.md). $\blacksquare$
