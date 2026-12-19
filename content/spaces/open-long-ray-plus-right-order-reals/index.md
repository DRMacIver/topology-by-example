---
name: 'Sum of the open long ray and the right order topology on a set of reals with no least and no greatest element'
aliases: []
construction:
  operator: sum
  args: [open-long-ray, right-order-reals]
forms:
  subject: 'the sum of the open long ray and the right order topology on a set of reals with no least and no greatest element'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the open long ray](../open-long-ray/index.md).
- $Y$ is [$\mathbb{R}$ with the right order topology](../right-order-reals/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../right-order-reals/torsion-homeomorphism-group.md) of $Y$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
