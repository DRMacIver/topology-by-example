---
name: 'Almost discrete spaces of size at least a measurable cardinal'
kind: general
concerns: {properties: [almost-discrete, metrizable, locally-finite, below-measurable], operators: [sum]}
status: lean
lean: TopologyByExample.BelowMeasurable.exists_almostDiscrete
---
## Statement

If a measurable cardinal exists, then for every [almost discrete](../properties/almost-discrete.md) space $Y$ there is a discrete space $A$ such that
$Y \sqcup A$ is almost discrete and has [cardinality at least some measurable cardinal](../properties/below-measurable.md). If $Y$ is [metrizable](../properties/metrizable.md) or
[locally finite](../properties/locally-finite.md), then so is $Y \sqcup A$.

## Proof

Let $A$ be a discrete space of measurable cardinality. Then $Y \sqcup A$ contains a copy of $A$, so it is at least as large. Its only point that is not
isolated is that of $Y$. [Sums of two metrizable spaces are metrizable](sum-metrizable.md). If every point of $Y$ has a finite neighbourhood in $Y$,
this is also a neighbourhood in $Y \sqcup A$, and the points of $A$ are isolated. $\blacksquare$
