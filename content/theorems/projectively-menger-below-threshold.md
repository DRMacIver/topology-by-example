---
name: Spaces below the dominating number are projectively Menger
kind: general
concerns: {properties: [projectively-menger]}
status: lean
lean: TopologyByExample.ProjectivelyMenger.of_small
---
## Statement

If $X$ has cardinality less than the [dominating number](../axioms/dominating-number-aleph-one.md)
$\mathfrak d$, it is [projectively Menger](../properties/projectively-menger.md).

## Proof

Every separable metrizable continuous image is second countable and
still has size below $\mathfrak d$. It is therefore
[Menger](small-cardinal-selection.md). $\blacksquare$
