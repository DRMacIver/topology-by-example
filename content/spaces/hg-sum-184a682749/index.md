---
name: 'Sum of the sum of the sum with $n+2$ slots of the $n$-th type and two copies of the rigid continuum cube and the large rigid dyadic continuum'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-growing-plus-two-copies-of-rigid-continuum-cube, large-rigid-dyadic-continuum]
forms:
  subject: 'the sum of the sum of the sum with $n+2$ slots of the $n$-th type and two copies of the rigid continuum cube and the large rigid dyadic continuum'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the rigid dendrite sum with $n+2$ slots of the $n$-th type](../rigid-slots-growing/index.md).
- $Y$ is [the disjoint sum of two copies of the rigid continuum cube](../two-copies-of-rigid-continuum-cube/index.md).
- $Z$ is [the large rigid dyadic continuum](../large-rigid-dyadic-continuum/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
