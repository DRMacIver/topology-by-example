---
name: 'Sum of the Boolean incidence sum and the right order topology on a set of reals with no least and no greatest element'
aliases: []
construction:
  operator: sum
  args: [boolean-incidence-sum, right-order-reals]
forms:
  subject: 'the sum of the Boolean incidence sum and the right order topology on a set of reals with no least and no greatest element'
---
## Definition

Let $X$ be [the Boolean incidence sum](../boolean-incidence-sum/index.md) and let $Y$ be [the right order topology on a set of reals with no least and no greatest element](../right-order-reals/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $Y$ [has an element of infinite order](../right-order-reals/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
