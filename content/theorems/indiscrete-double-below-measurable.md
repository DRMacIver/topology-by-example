---
name: "The indiscrete double and measurable cardinals"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.double_belowMeasurable
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $X\times I_2$. Conversely a set of cardinality $2$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a product of two sets which do. $\blacksquare$
