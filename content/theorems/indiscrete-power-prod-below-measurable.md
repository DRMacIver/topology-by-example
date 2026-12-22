---
name: "The power-continuum indiscrete product and measurable cardinals"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.power_belowMeasurable
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X\times I_{2^{\mathfrak{c}}}$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $X\times I_{2^{\mathfrak{c}}}$. Conversely a set of cardinality $2^{\mathfrak{c}}$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a product of two sets which do. $\blacksquare$
