---
name: 'Sum of the real projective plane and the sparse diagonal grid'
aliases: []
construction:
  operator: sum
  args: [real-projective-plane, sparse-gap-grid]
forms:
  subject: 'the sum of the real projective plane and the sparse diagonal grid'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the real projective plane](../real-projective-plane/index.md).
- $Y$ is [the sparse diagonal grid](../sparse-gap-grid/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../real-projective-plane/torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
