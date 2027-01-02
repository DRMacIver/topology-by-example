---
name: Quasi-metrizable spaces of cardinality at least some measurable cardinal
kind: general
status: lean
lean: TopologyByExample.BelowMeasurable.exists_quasiMetrizable_iff
concerns:
  properties: [quasi-metrizable, below-measurable]
---
## Statement

There is a [quasi-metrizable](../properties/quasi-metrizable.md) space whose
[cardinality is at least some measurable cardinal](../properties/below-measurable.md)
if and only if a measurable cardinal exists.

## Proof

A counterexample to the cardinal bound gives a
[measurable cardinal](existence-above-measurable.md). Conversely, given
a measurable cardinal take a [discrete space](existence-discrete-above-measurable.md)
of that cardinality. Its discrete metric is complete, so the space is
[completely quasi-metrizable](completely-metrizable-implies-completely-quasi-metrizable.md) and hence
[quasi-metrizable](completely-quasi-metrizable-implies-quasi-metrizable.md). $\blacksquare$
