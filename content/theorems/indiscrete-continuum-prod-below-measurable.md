---
name: "The continuum indiscrete product and measurable cardinals"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.continuum_belowMeasurable
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $X\times I_{\mathfrak{c}}$. Conversely a set of cardinality $\mathfrak{c}$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a product of two sets which do. $\blacksquare$
