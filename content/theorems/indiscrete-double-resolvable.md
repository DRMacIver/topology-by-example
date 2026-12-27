---
name: 'The indiscrete double is resolvable'
kind: transfer
operator: indiscrete-double
clauses:
  - [result.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.indiscreteDouble
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md)
$X\times I_2$ is [resolvable](../properties/resolvable.md).

## Proof

The indiscrete factor has two distinct points, each of which forms a
dense singleton. Thus it is [resolvable](nondegenerate-indiscrete-implies-resolvable.md),
which suffices for [the product](product-resolvable-factor.md). $\blacksquare$
