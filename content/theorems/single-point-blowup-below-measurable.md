---
name: "The single-point indiscrete blow-up and measurable cardinals"
kind: transfer
operator: single-point-blowup
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.blowOne_belowMeasurable
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\hat X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $\hat X$. Conversely $\hat X$ is empty or has cardinality $|X|+1$, a set of cardinality $1$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a union of two sets which do. $\blacksquare$
