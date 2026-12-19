---
name: 'Sum of the cofinite topology on a countably infinite set and the sum of finitely punctured tori'
aliases: []
construction:
  operator: sum
  args: [cofinite-naturals, punctured-tori]
forms:
  subject: 'the sum of the cofinite topology on a countably infinite set and the sum of finitely punctured tori'
---
## Definition

Let $X$ be [the cofinite topology on a countably infinite set](../cofinite-naturals/index.md) and let $Y$ be [the sum of finitely punctured tori](../punctured-tori/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $X$ [is uncountable](../cofinite-naturals/countable-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-countable-homeo-reflects.md) by extending each map by the identity on the other summand.
