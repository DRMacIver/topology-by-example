---
name: 'Sum of the sum of the sum with one slot of the first type and two of each other type and two copies of the rigid continuum cube and the component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-one-then-two-plus-two-copies-of-rigid-continuum-cube, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum of the sum with one slot of the first type and two of each other type and two copies of the rigid continuum cube and the component of the nonseparable rigid CW complex'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the rigid dendrite sum with one slot of type $0$ and two of each other type](../rigid-slots-one-then-two/index.md).
- $Y$ is [the disjoint sum of two copies of the rigid continuum cube](../two-copies-of-rigid-continuum-cube/index.md).
- $Z$ is [the component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

[Uncountably many distinct autohomeomorphisms](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) of $X$
extend by the identity on the complement. Thus the
[sum has uncountably many autohomeomorphisms](../../theorems/sum-countable-homeo-reflects.md).
