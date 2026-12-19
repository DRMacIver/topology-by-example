---
name: 'Sum of two copies of the right order topology on a set of reals with no least and no greatest element and the sum of the cocountable topology on an uncountable set and the sum of finitely punctured tori'
aliases: []
construction:
  operator: sum
  args: [two-copies-of-right-order-reals, cocountable-reals-plus-punctured-tori]
forms:
  subject: 'the sum of two copies of the right order topology on a set of reals with no least and no greatest element and the sum of the cocountable topology on an uncountable set and the sum of finitely punctured tori'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the disjoint sum of two copies of $\mathbb{R}$ with the right order topology](../two-copies-of-right-order-reals/index.md).
- $Y$ is [$\mathbb{R}$ with the cocountable topology](../cocountable-reals/index.md).
- $Z$ is [the sum of finitely punctured tori](../punctured-tori/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../cocountable-reals/torsion-homeomorphism-group.md) of $Y$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
