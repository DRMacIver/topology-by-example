---
name: 'Sum of an incidence space of a nonabelian group with an element of infinite order and the one-point space'
aliases: []
construction:
  operator: sum
  args: [incidence-nonabelian-nontorsion, one-point-space]
forms:
  subject: 'the sum of an incidence space of a nonabelian group with an element of infinite order and the one-point space'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $S_3\times\mathbb{Z}$](../incidence-nonabelian-nontorsion/index.md).
- $Y$ is [the one-point space](../one-point-space/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/incidence-spaces/values/not-torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
