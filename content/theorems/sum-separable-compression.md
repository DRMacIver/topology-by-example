---
name: A disjoint sum has a separable metrizable compression iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: separable-compression
lean_universe: shared
status: lean
lean: TopologyByExample.SeparableCompression.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has a
[separable metrizable compression](../properties/separable-compression.md)
if and only if both summands do.

## Proof

A space with such a compression is
[submetrizable](separable-compression-implies-submetrizable.md)
and has [cardinality at most $\mathfrak c$](separable-compression-implies-cardinality-at-most-c.md),
hence [density at most $\mathfrak c$](cardinality-at-most-c-implies-density-at-most-c.md).
Conversely, [submetrizability and the density bound suffice](submetrizable-density-at-most-c-implies-separable-compression.md).
Both [submetrizability](sum-submetrizable.md) and
[density at most $\mathfrak c$](sum-density-at-most-c.md) hold of a disjoint
sum exactly when they hold of both summands. $\blacksquare$
