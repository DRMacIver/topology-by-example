---
name: 'Sum of the sum of an incidence space of an abelian group with an element of infinite order and an incidence space of a non-Boolean abelian torsion group and the sum of the one-point space and van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-nontorsion-plus-incidence-abelian-torsion, one-point-space-plus-van-mill-boolean-group]
forms:
  subject: 'the sum of the sum of an incidence space of an abelian group with an element of infinite order and an incidence space of a non-Boolean abelian torsion group and the sum of the one-point space and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z \sqcup W$ of the following spaces.

- $X$ is [the incidence space of $\mathbb{Z}$](../incidence-abelian-nontorsion/index.md).
- $Y$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Z$ is [the one-point space](../one-point-space/index.md).
- $W$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/incidence-spaces/values/not-torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
