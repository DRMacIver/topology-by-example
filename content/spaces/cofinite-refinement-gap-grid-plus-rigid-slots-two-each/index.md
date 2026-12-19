---
name: 'Gap grid with finite deletions $\sqcup$ rigid dendrite sum with two copies of each type'
aliases: []
construction:
  operator: sum
  args: [cofinite-refinement-gap-grid, rigid-slots-two-each]
forms:
  subject: 'the sum of the gap grid with finite deletions and the sum with two slots of each type'
---
## Definition

Let $X$ be [the gap grid with finite deletions](../cofinite-refinement-gap-grid/index.md) and let $Y$ be [the rigid dendrite sum with two slots of each type](../rigid-slots-two-each/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md).
