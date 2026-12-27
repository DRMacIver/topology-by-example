---
name: 'The countable indiscrete product is resolvable'
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [result.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.prod_indiscrete
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md)
$X\times I_{\aleph_0}$ is [resolvable](../properties/resolvable.md).

## Proof

The indiscrete factor has two distinct points, each of which forms a
dense singleton. Thus it is [resolvable](nondegenerate-indiscrete-implies-resolvable.md),
which suffices for [the product](product-resolvable-factor.md). $\blacksquare$
