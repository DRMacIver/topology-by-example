---
name: 'Sum of the finite discrete space with at least two points and the sparse diagonal grid'
aliases: []
construction:
  operator: sum
  args: [finite-discrete, sparse-gap-grid]
forms:
  subject: 'the sum of the finite discrete space with at least two points and the sparse diagonal grid'
---
## Definition

Let $X$ be [the two-point discrete space $\{0,1\}$](../finite-discrete/index.md) and let $Y$ be [the sparse diagonal grid](../sparse-gap-grid/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $Y$ [has an element of infinite order](../sparse-gap-grid/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
