---
name: 'One-point compactification of a rigid dendrite sum with two copies of type $0$ and one of each other type $\sqcup$ two copies of the rigid continuum cube'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-two-then-one-compactified, two-copies-of-rigid-continuum-cube]
forms:
  subject: 'the sum of the compactified sum with two slots of the first type and one of each other type and two copies of the rigid continuum cube'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the one-point compactification of the rigid dendrite sum with two slots of type $0$ and one of each other type](../rigid-slots-two-then-one-compactified/index.md).
- $Y$ is [the disjoint sum of two copies of the rigid continuum cube](../two-copies-of-rigid-continuum-cube/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The summand $X$ [is not rigid](../../families/rigid-slot-compactifications/values/rigid-false.md),
so the [whole sum is not rigid](../../theorems/sum-not-rigid-clauses.md).
