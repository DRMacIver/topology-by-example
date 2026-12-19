---
name: 'Sum of the gap grid and the periodic incidence sum'
aliases: []
construction:
  operator: sum
  args: [gap-grid, periodic-incidence-sum]
forms:
  subject: 'the sum of the gap grid and the periodic incidence sum'
---
## Definition

Let $X$ be [the gap grid](../gap-grid/index.md) and let $Y$ be [the periodic incidence sum](../periodic-incidence-sum/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $Y$ [is uncountable](../periodic-incidence-sum/countable-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-countable-homeo-reflects.md) by extending each map by the identity on the other summand.
