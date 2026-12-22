---
name: "The countable indiscrete product and measurable cardinals"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.countable_belowMeasurable
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $X\times I_{\aleph_0}$. Conversely a set of cardinality $\aleph_0$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a product of two sets which do. $\blacksquare$
