---
name: 'Sum of an incidence space of a non-Boolean abelian torsion group and van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, van-mill-boolean-group]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The nonempty clopen summands separate the space, so the
[sum is disconnected](../../theorems/sum-not-connected.md).
