---
name: 'Sum of the sum of a point and the Sierpiński space and van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [point-plus-sierpinski, van-mill-boolean-group]
forms:
  subject: 'the sum of the sum of a point and the Sierpiński space and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the one-point space](../one-point-space/index.md).
- $Y$ is [the Sierpiński space](../sierpinski-space/index.md).
- $Z$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The summand $Y$ [is not T₁](../sierpinski-space/t1.md),
so the [whole sum is not T₁](../../theorems/sum-t1.md).
