---
name: 'Sum of an incidence space of an abelian group with an element of infinite order and the sum of two rigid compact dendrites'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-nontorsion, two-rigid-dendrites]
forms:
  subject: 'the sum of an incidence space of an abelian group with an element of infinite order and the sum of two rigid compact dendrites'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the incidence space of $\mathbb{Z}$](../incidence-abelian-nontorsion/index.md).
- $Y$ is [the rigid compact dendrite](../rigid-dendrite/index.md).
- $Z$ is [the rigid compact dendrite](../rigid-dendrite/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/incidence-spaces/values/not-torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
