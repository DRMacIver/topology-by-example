---
name: 'Sum of the sum of an incidence space of a non-Boolean abelian torsion group and an incidence space of a Boolean group and the sum of the one-point space and van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion-plus-incidence-boolean, one-point-space-plus-van-mill-boolean-group]
forms:
  subject: 'the sum of the sum of an incidence space of a non-Boolean abelian torsion group and an incidence space of a Boolean group and the sum of the one-point space and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z \sqcup W$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_2$](../incidence-boolean/index.md).
- $Z$ is [the one-point space](../one-point-space/index.md).
- $W$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The unique point of $Z$ is isolated, since each [summand is open](../../operators/sum.md).
