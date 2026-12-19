---
name: 'Sum of the open extension of the one-point space and the sparse diagonal grid'
aliases: []
construction:
  operator: sum
  args: [one-point-open-extension, sparse-gap-grid]
forms:
  subject: 'the sum of the open extension of the one-point space and the sparse diagonal grid'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the open extension of the one-point space](../one-point-open-extension/index.md).
- $Y$ is [the sparse diagonal grid](../sparse-gap-grid/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../sparse-gap-grid/torsion-homeomorphism-group.md) of $Y$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
