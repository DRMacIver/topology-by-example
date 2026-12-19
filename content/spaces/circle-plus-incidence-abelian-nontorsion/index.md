---
name: 'Sum of the circle and an incidence space of an abelian group with an element of infinite order'
aliases: []
construction:
  operator: sum
  args: [circle, incidence-abelian-nontorsion]
forms:
  subject: 'the sum of the circle and an incidence space of an abelian group with an element of infinite order'
---
## Definition

Let $X$ be [the circle](../circle/index.md) and let $Y$ be [an incidence space of an abelian group with an element of infinite order](../incidence-abelian-nontorsion/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $X$ [has an element of infinite order](../circle/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
