---
name: 'Countable extent and the strong Choquet property in a measure refinement'
kind: general
concerns:
  properties: [countable-extent, strongly-choquet, countable, lindelof]
status: lean
lean: TopologyByExample.MeasureInterval.countable_of_strong_extent
---
## Statement

Let $Y$ be a [strongly Choquet](../properties/strongly-choquet.md)
subspace of a [measure refinement](measure-traces-closures.md) of
a set of finite outer measure. If $Y$ has
[countable extent](../properties/countable-extent.md), it is countable.

## Proof

By the [game criterion](measure-traces-strongly-choquet.md), $Y$
is Lebesgue measurable. If it had positive measure, it would
contain a positive-measure Borel set and therefore a
[null subset of cardinality $\mathfrak c$](standard-borel-null-continuum.md).
This would give an uncountable
[closed discrete subset](measure-traces-null.md) of $Y$.
Thus $Y$ is itself null, so it is discrete. Its countable extent
now forces countability. $\blacksquare$
