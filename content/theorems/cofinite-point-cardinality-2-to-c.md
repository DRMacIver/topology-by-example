---
name: Cardinality of a cofinite-point extension at the power of the continuum
kind: transfer
operator: cofinite-point
rule: iff-all
property: cardinality-2-to-c
status: lean
lean: TopologyByExample.CofinitePoint.powerContinuum_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[cardinality $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md)
if and only if $X$ does.

## Proof

*For infinite $X$.* The two cardinalities agree since adding one point
preserves any infinite cardinality.

*For finite $X$.* Both cardinalities are finite. $\blacksquare$
