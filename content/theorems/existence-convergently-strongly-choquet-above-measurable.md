---
name: Convergently strongly Choquet spaces of cardinality at least some measurable cardinal
kind: general
status: lean
lean: TopologyByExample.BelowMeasurable.exists_convergentlyStronglyChoquet_iff
concerns:
  properties: [convergently-strongly-choquet, below-measurable]
---
## Statement

There is a [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) space whose
[cardinality is at least some measurable cardinal](../properties/below-measurable.md)
if and only if a measurable cardinal exists.

## Proof

A counterexample to the cardinal bound gives a
[measurable cardinal](existence-above-measurable.md). Conversely, given
a measurable cardinal take a [discrete space](existence-discrete-above-measurable.md)
of that cardinality. Its discrete metric is complete, so the space is
[completely quasi-metrizable](completely-metrizable-implies-completely-quasi-metrizable.md) and hence
[convergently strongly Choquet](completely-quasi-metrizable-implies-convergently-strongly-choquet.md). $\blacksquare$
