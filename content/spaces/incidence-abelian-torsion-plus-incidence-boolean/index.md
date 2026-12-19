---
name: 'Incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$ $\sqcup$ incidence space of $\bigoplus_{n\in\mathbb{N}} C_2$'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, incidence-boolean]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and an incidence space of a Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_2$](../incidence-boolean/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The nonempty clopen summands separate the space, so the
[sum is disconnected](../../theorems/sum-not-connected.md).
