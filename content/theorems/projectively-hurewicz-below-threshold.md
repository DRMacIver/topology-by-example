---
name: Spaces below the bounding number are projectively Hurewicz
kind: general
concerns: {properties: [projectively-hurewicz]}
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.of_small
---
## Statement

If $X$ has cardinality less than the [bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$, it is [projectively Hurewicz](../properties/projectively-hurewicz.md).

## Proof

Every separable metrizable continuous image is second countable and
still has size below $\mathfrak b$. It is therefore
[Hurewicz](small-cardinal-selection.md). $\blacksquare$
