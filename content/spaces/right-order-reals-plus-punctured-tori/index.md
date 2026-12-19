---
name: 'Sum of the right order topology on a set of reals with no least and no greatest element and the sum of finitely punctured tori'
aliases: []
construction:
  operator: sum
  args: [right-order-reals, punctured-tori]
forms:
  subject: 'the sum of the right order topology on a set of reals with no least and no greatest element and the sum of finitely punctured tori'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [$\mathbb{R}$ with the right order topology](../right-order-reals/index.md).
- $Y$ is [the sum of finitely punctured tori](../punctured-tori/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../right-order-reals/torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
