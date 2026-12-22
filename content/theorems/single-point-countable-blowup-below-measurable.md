---
name: "The countable single-point blow-up and measurable cardinals"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: below-measurable
status: lean
lean: TopologyByExample.IndiscreteProducts.blowCountable_belowMeasurable
---
## Statement

The [countable single-point blow-up](../operators/single-point-countable-blowup.md) $\hat X$ has [cardinality below every measurable cardinal](../properties/below-measurable.md) if and only if $X$ does.

## Proof

$X$ injects into $\hat X$. Conversely $\hat X$ is empty or has cardinality $|X|+\aleph_0$, a set of cardinality $\aleph_0$ lies below every measurable cardinal, since these are strong limit cardinals above $\aleph_0$, and so does a union of two sets which do. $\blacksquare$
